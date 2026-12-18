Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616861;
	b=N18zpDdobMXLWkEEX0umknhsTkbZuARbc/Zi+Y8njeVOcFhljrMrnJWp6Utt/WlapFgT
	 sNmWwc47NaZsxDL7uek+AMPZc5rQEN3uh0HS07jYJ0FHDG8gVWeWT1Dh+O6EwwHQapZbh
	 n+s4adjq8Gxl3ImmCcdxShKwNzXsLQV0eIzAeyM/QAegMD9dgquo6Xczid+fwiKMOxvCv
	 0lJrqGHZN/kqq8D8osEoQTq7DDRfDcsuigrJ6bFu04wQwn8ULOmzIFi0OzDhQSxYTRqlW
	 RPJnafHeb8ptJ/F0b6eSDpL4Zyri68GCI5rD50i8GefvnqSGklFCMArOXw5gv4N04bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616861;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=439HZlFas97dg0L96xLgljXdn7UHqt9hVPc96nwMJUw=;
	b=Kvqcmf2BW+bRgSC0sr4c5Brm6cRr7ChpnIaCdvvLOjgLFPMhMMpnu9Mu7T0wEtXDN+L6
	 L14W8lYpA6sXtBj5mZ3WrEOPvxt8MA8zklIKMSDOvQdn2IeUcBsbmbCdic8u3eMzHDDHt
	 1/LcYXLNfGcEdco5mXKFRNyr2Y+BW6UOsDXF6uJ2AsWK+6U/s2AIe4PIyi2nzjoQtnJvL
	 BcTlXERwpKSD1ZgShjzbJ4hUdiO7mtWZApjsAJfAUHDFBNTAS8SpRMroniGzazPxSN3y+
	 L4IelWH4+M3fAPGfEvCVhZeRk5NnvE0ddfAsOXURz4nzoj9Ut6D+Faw+fUwP7mVcj9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rx0iWD82;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092B5606A32D
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 18:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rx0iWD82
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616860;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=439HZlFas97dg0L96xLgljXdn7UHqt9hVPc96nwMJUw=;
	b=Rx0iWD82o4YjDm9NkAFUfglNf0OSXYRDCBvtzLLIymmi1afBmwyK4emPRxBsZAeV7PJosr
	IvV8HJB6geD9fCauVWpiEioWfKS8NXtBD9lcY6KafIC37mc9H0ST9H42tNorm41gA5I8vb
	LRl4Vg0hje7GcPsQR2DLlj7KeIeLLMc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-691-0PpK6NiDPWOuodruU2cGoQ-1; Fri,
 18 Dec 2026 18:00:56 +0000
X-MC-Unique: 0PpK6NiDPWOuodruU2cGoQ-1
X-Mimecast-MFC-AGG-ID: 0PpK6NiDPWOuodruU2cGoQ_1797616854
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 04E47180049F;
	Fri, 18 Dec 2026 18:00:54 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2FDBF1956086;
	Fri, 18 Dec 2026 18:00:53 +0000 (UTC)
Date: Fri, 18 Dec 2026 13:00:52 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: virtio-comment@lists.linux.dev, hreitz@redhat.com, mst@redhat.com,
	cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
	atolani@redhat.com, manos.pitsidianakis@linaro.org,
	borntraeger@linux.ibm.com, pkrempa@redhat.com
Subject: Re: [PATCH v2 1/1] virtio-blk: Support extended device identifiers
Message-ID: <20261218180052.GC145548@shajnocz.csb>
References: <20261216202801.131054-1-kwolf@redhat.com>
 <20261216202801.131054-2-kwolf@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261216202801.131054-2-kwolf@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8xIwcCusXiG0kHxInZHMVz502EuvzFMWjeKYcn0LzXw_1797616854
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 09:28:01PM +0100, Kevin Wolf wrote:
> So far, VIRTIO_BLK_T_GET_ID requests returned arbitrary ASCII strings
> that were limited to 20 bytes and had no particular meaning attached.
> Both of these properties are too limiting for some use cases.
> 
> While in theory, 20 ASCII bytes are enough to distinguish all devices of
> a single machine, in practice users want descriptive names and sometimes
> can't even freely choose the identifier. A common case is conversion of
> an existing VM from a different device type while keeping the existing
> (potentially longer) identifier so that the disk can still be recognised
> with an identifier stored before the conversion.
> 
> A different use case involves identifying the disk with a WWID, which
> should be separate from the serial and have a defined structure and
> meaning.
> 
> This adds a flag VIRTIO_BLK_F_EXT_GET_ID to enable an extended form of
> the request type that supports multiple different identifier types and
> identifier lengths up to 255 bytes.
> 
> There are two noteworthy compatibility considerations:
> 
> - There are concerns that applications might exist that cannot handle an
>   extension of the existing identifier (now called serial in agreement
>   with the implementations in Linux and QEMU) to more than 20 bytes.
>   Code searches showed that some applications and scripts read the
>   "serial" sysfs property. While no applications are known that would
>   break with longer serials and it is generally expected that new VMs
>   can make use of longer strings without any problems, an alternative
>   device identifcation string is introduced so that a short serial can
>   be kept while still making a longer string available to the driver in
>   cases where this is needed.
> 
> - QEMU has an implementation bug that makes it accept a configuration
>   with serials longer than 20 bytes, but truncates it to 20 bytes in
>   VIRTIO_BLK_T_GET_ID. This has no impact on the device behaviour
>   specified in this change, but drivers may want to facilitate upgrades
>   from truncated serials to their full version by exposing the device
>   both with the full serial and a version truncated to 20 bytes (e.g.
>   for symlinks created in udev rules).
> 
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> Fixes: https://github.com/oasis-tcs/virtio-spec/issues/252
> ---
>  device-types/blk/description.tex | 81 ++++++++++++++++++++++++++++++--
>  1 file changed, 76 insertions(+), 5 deletions(-)

Please go ahead and request a vote:

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>


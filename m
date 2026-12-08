Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750221;
	b=ECHzBz90JCr7LNFfN8JWqp/zdtQfETulY43KEaU3V4AgVgqu0tzsWKm7xJsQbCUPNP4p
	 wAv2qtvw4ItfX291tmEi7NkOzDyGV+DeAWfU07SRKx4E1FPgIcvsMNtXgwtiI731+Y57K
	 5gnidar+5OLE7i3nQoHwfcr4+qQ2XVtxq/kH3vtO4MpRGxbK3R7jAiEW92oZKn89xN26Z
	 qxegkcfpuY6iI6ujKlFpqgtD4nsuqlbkVZXgsfpf3xEoRuntUZ0mr5C9uT1/AfTzgpH6R
	 AI7lA76WcO9Hy3UCLGZV25qtYsluPdYEfp9DtBNDgExVn9idybI5WZ4yZ6nxPsiXhTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750221;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=HLOu7LSe7pB2xAfS1DzsM2AAjC7oDcgyz3kmEK+RO8w=;
	b=0jBjXmd42N3n8G3PDf3MTEzLt/NYgMjyDnM9SRCdlJqheX98BvxK5FX8wYNwtMmOK4om
	 WEcv2b+pixy2w+nWNKmH5ugHzuAwhcclqAPQwiqMcb25srcvKz3U4SGOOW6B4xAE+bAUo
	 TpVbq8KYDFRbOJ+vO6BWKdKySAdZ9/Vs8qTCfM6FMNLLAmsdmya3TiKbvuJeAVEFsGn+i
	 vzUpuGrPChacCy5Zfhve1KuoTMkGjoZfKJmAqt5kYcPGa5hp6XxGex3FOnsbtRego2WKA
	 eUEiLmrVGY87ZYqNdPm8N429AwqhJb35DsYmvmhmrU+iMHAsiqn2C4Y3Cqix/BchQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RM3SKZwL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1BA606A31D
	for <virtio-comment@lists.linux.dev>; Tue,  8 Dec 2026 17:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RM3SKZwL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796750219;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HLOu7LSe7pB2xAfS1DzsM2AAjC7oDcgyz3kmEK+RO8w=;
	b=RM3SKZwLSUUV43nlKPh+NswGQRV3PQPwJwiv4sBKtL22V+LqmqkFOxFt19GRcd35qffQ//
	+GHo3gtqpbT5VeUDZvfHIpyUU6WoKeY9Bus7adUv2MziMCcNX8FHZu53/jqQHqyrpFEIwV
	Vqm/RSXiLIDtD1vSU6yHvnrbN7eICgI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-350-268h5XKyN1uJ7tDD2J0YZA-1; Tue,
 8 Dec 2026 17:16:57 +0000
X-MC-Unique: 268h5XKyN1uJ7tDD2J0YZA-1
X-Mimecast-MFC-AGG-ID: 268h5XKyN1uJ7tDD2J0YZA_1796750217
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DB9F31877ED8
	for <virtio-comment@lists.linux.dev>; Tue,  8 Dec 2026 17:16:56 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.37])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0354019560BD;
	Tue,  8 Dec 2026 17:16:54 +0000 (UTC)
Date: Tue, 8 Dec 2026 18:16:52 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: virtio-comment@lists.linux.dev, rjones@redhat.com, mst@redhat.com,
	cohuck@redhat.com
Subject: Re: [PATCH 1/1] virtio-blk: Support extended device identifiers
Message-ID: <axg7hJzoaaV8GiXM@redhat.com>
References: <20261204093804.16684-1-kwolf@redhat.com>
 <20261204093804.16684-2-kwolf@redhat.com>
 <20261207205151.GA90549@shajnocz.csb>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207205151.GA90549@shajnocz.csb>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7ECpp-bqTrHJjOmlZH9iZNJ59vCIdO2xBsn_MDIcS_U_1796750217
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 07.12.2026 um 21:51 hat Stefan Hajnoczi geschrieben:
> On Fri, Dec 04, 2026 at 10:38:04AM +0100, Kevin Wolf wrote:
> > So far, VIRTIO_BLK_T_GET_ID requests returned arbitrary ASCII strings
> > that were limited to 20 bytes and had no particular meaning attached.
> > Both of these properties are too limiting for some use cases.
> > 
> > While in theory, 20 ASCII bytes are enough to distinguish all devices of
> > a single machine, in practice users want descriptive names and sometimes
> > can't even freely choose the identifier. A common case is conversion of
> > an existing VM from a different device type while keeping the existing
> > (potentially longer) identifier so that the OS can stilll recognise the
> > disk with an identifier it stored before the conversion (e.g. think of
> > /dev/disk/by-id/ paths).
> 
> The use case of being able to pass in an external identifier that is
> longer than 20 bytes is valid, but I'm dubious of the idea that the
> guest OS will still be able to recognize the device after switching to
> virtio-blk.
> 
> Supporting longer serial strings does not eliminate the need to modify
> the guest (e.g. custom udev rules to create symlinks that look like
> SCSI).

Yes, I should probably remove that example from the commit message.

I think it was part of the original motivation, I suppose with a udev
rule added during conversion as Rich mentioned, but if you do that, you
sohould already have a list of well-known devices available and could do
any arbitrary mapping between serials and symlink paths. So it's not a
good example for something it enables.

> > A different use case involves identifying the disk with a WWID, which
> > should be separate from the serial and have a defined structure and
> > meaning.
> > 
> > This adds a flag VIRTIO_BLK_F_EXT_GET_ID to enable an extended form of
> > the request type that supports multiple different identifier types and
> > identifier lengths up to 255 bytes.
> > 
> > There are two noteworthy compatibility considerations:
> > 
> > - There are concerns that applications might exist that cannot handle an
> >   extension of the existing identifier (now called serial in agreement
> >   with the implementations in Linux and QEMU) to more than 20 bytes.
> >   While no such applications are known and it is generally expected that
> >   new VMs can make use of longer strings without any problems, an
> >   alternative device identifcation string is introduced so that a short
> >   serial can be kept while still making a longer string available to the
> >   driver.
> 
> Sounds good. It might be worth mentioning that code searches on GitHub
> showed that scripts and application access the virtio-blk "serial" sysfs
> property directly - these are the users who are at risk of breakage if
> the serial string changes size. The sysfs attr isn't documented as
> stable, so in theory no one should rely on it, but in practice it seems
> software does (and it's possible that some applications read into a
> hardcoded 20-byte buffer).

Ok, I can add that.

> > - QEMU has an implementation bug that makes it accept a configuration
> >   with serials longer than 20 bytes, but truncates it to 20 bytes in
> >   VIRTIO_BLK_T_GET_ID. This has no impact on the device behaviour
> >   specified in this change, but drivers may want to facilitate upgrades
> >   from truncated serials to their full version by exposing the device
> >   both with the full serial and a version truncated to 20 bytes (e.g.
> >   for symlinks created in udev rules).
> > 
> > Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> > ---
> >  device-types/blk/description.tex | 80 ++++++++++++++++++++++++++++++--
> >  1 file changed, 75 insertions(+), 5 deletions(-)
> > 
> > diff --git a/device-types/blk/description.tex b/device-types/blk/description.tex
> > index 3b3a4e7..e8408c0 100644
> > --- a/device-types/blk/description.tex
> > +++ b/device-types/blk/description.tex
> > @@ -73,6 +73,10 @@ \subsection{Feature bits}\label{sec:Device Types / Block Device / Feature bits}
> >      VIRTIO_BLK_REQ_FLAG_OUT_FUA flag in the \field{flags} bitfield of the
> >      \field{virtio_blk_req} structure for VIRTIO_BLK_T_OUT requests.
> >  
> > +\item[VIRTIO_BLK_F_EXT_GET_ID (20)] Device supports the extended version of the
> > +    VIRTIO_BLK_T_GET_ID request type, which enables multiple identifier types
> > +    and longer values.
> > +
> >  \end{description}
> >  
> >  \subsubsection{Legacy Interface: Feature bits}\label{sec:Device Types / Block Device / Feature bits / Legacy Interface: Feature bits}
> > @@ -122,7 +126,9 @@ \subsection{Device configuration layout}\label{sec:Device Types / Block Device /
> >          le32 max_write_zeroes_sectors;
> >          le32 max_write_zeroes_seg;
> >          u8 write_zeroes_may_unmap;
> > -        u8 unused1[3];
> > +        u8 serial_len;
> > +        u8 device_id_len;
> > +        u8 scsi_name_len;
> 
> Are these necessary? The driver can tell how long the string is either
> by searching for the NUL terminator or by looking at struct
> vring_used_elem's len field.

When I came up with length fields, it was for at least two reasons that
I remember.

The first was that I was thinking of the actual identifier as having no
length limit any more, so the driver wouldn't know how many bytes it has
to query in GET_ID. With the practical limitation of u8 to 255 bytes,
maybe just requiring the driver to always use a full 256 bytes buffer is
reasonable enough, though. Linux uses a whole page anyway that stays
only allocated for the query. The Windows driver currently reads
directly into a permanently allocated 20 bytes buffer in
ADAPTER_EXTENSION.

The other reason was that I thought drivers could decline the feature
flag if they see that an identifier is longer than they can support. I'm
not sure how important this is, but it would be a way to signal a
problem to the hypervisor, which could then warn the user.

So I think we could do without it, but maybe it does have some value.

Kevin


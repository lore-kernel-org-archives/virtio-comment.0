Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988035;
	b=TizG2GvWezSU7yNOv7afhFU7bgpeziMjgm+33deoF+hraMfInDeM2sWfBzAIYRNYXJ/H
	 yMbm1/6lyvSb9k44YpdVoFQ0GQgSiXD1fLa4TOjGfu3J+se3iyBQKp/Q4rgnCi4RTVS3p
	 X0NqNHIm3aCWjcPdIeO9KQ5VCFoIcwJrk3ll7TZe0OPDk5jOhgmqF9336ZZA3PdoK9YYa
	 h3uURxPIW26L1ZQVNAPw2QYqGK4OJ4evDXMXkI+WxYoWJJP/jPo2UrK8p+Pk4njwAkJPu
	 bdzg2zs2DrVFJBZWgvjQH+PM1abnsh/OMYUEqWY+WOYYe5/lNA0YHhXnh5/owlNRyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988035;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=tce9Om0BkXQXjaOOV8k829vxfJ1zM6A5j0wfdlc7ZoE=;
	b=igy/xge/5OvyD8u1uG5f6ivq5Gm6W9ivitx2icMOvohhdhtLK7Yet/LU7QKZjLE2YLvR
	 1x4BFJaGi1+nmfAdxBxdg9uav4upuniJkEgr4D+fXXbXiZNrJXoo/VIm+f+H2d9XUJJUh
	 7oIYLXFTA6FeGtmHlxChc+/Y506qoKG15xT2A/WTTRAMRHs817ZebtMgXShg9ZvE9v6Zr
	 TcHHcwr4+WPR9D1e1UvUlKdRhecNXR5bphOBvT/N1Ee0QLg/VnCHYTtpXJg/0KeDXfXQD
	 /A/ujdSHNo5gul8nAyZSiPtgtmHZzMApx5BzuZGL0sqlrK2reSGF+BSzjlu2u7zQ2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q2jzvqto;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C58606A682
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 11:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C58606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q2jzvqto
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796988033;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tce9Om0BkXQXjaOOV8k829vxfJ1zM6A5j0wfdlc7ZoE=;
	b=Q2jzvqtoG1dlD5XQeklcF7DLq4Y+xzu3pzws4XzC76Jqr6cXrtLh4miAx9k+mW6lEvAy6p
	QMp7CdTr96q4L/pZJFf76qRqAzDES9bklRz9ZYFmpxHlKuYyVSnlXQqGLOKS3jC4BrCnPn
	q3AVN5/3b/JtaH7dmGipHhp5uoGHktk=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-304-FVmio6tTMVGbTiUucplRiQ-1; Fri,
 11 Dec 2026 11:20:29 +0000
X-MC-Unique: FVmio6tTMVGbTiUucplRiQ-1
X-Mimecast-MFC-AGG-ID: FVmio6tTMVGbTiUucplRiQ_1796988028
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6DE5419560AA;
	Fri, 11 Dec 2026 11:20:28 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.48])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0508D180047A;
	Fri, 11 Dec 2026 11:20:25 +0000 (UTC)
Date: Fri, 11 Dec 2026 12:20:23 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Alberto Faria <afaria@redhat.com>
Cc: mvaralar@redhat.com, dverkamp@chromium.org,
	virtio-comment@lists.linux.dev, stefanha@redhat.com, mst@redhat.com,
	dlemoal@kernel.org
Subject: Re: [PATCH] virtio-blk: Add FUA flag for ZONE_APPEND requests
Message-ID: <axvcd2lVwkXcGBQw@redhat.com>
References: <20261211082503.328609-1-afaria@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261211082503.328609-1-afaria@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hAkxqqpg8RddnFTDIXPsc-oILd1TC2JLl_KKNsb94ak_1796988028
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 11.12.2026 um 09:25 hat Alberto Faria geschrieben:
> Add a VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA request flag for use with
> VIRTIO_BLK_T_ZONE_APPEND requests, and a corresponding
> VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA feature bit.
> 
> This extends the existing FUA support on OUT requests to ZONE_APPEND
> requests.
> 
> Signed-off-by: Alberto Faria <afaria@redhat.com>

Just for the record: I don't think that a Linux maintainer requesting an
additional feature before they agree to merging support for a different
feature in the guest driver is the best motivation for a spec change
and burning a feature flag as long as we don't know of anyone who is
actually interested in implementing this.

As FUA is mostly a performance optimisation and I believe zoned storage
was added in virtio-blk mostly as a tool for development, I'm not sure
how much demand there really is.

Let me CC Damien who asked about the special handling on zone append in
the Linux patch to see if there is real interest in this feature, or if
it was just surprise that the device doesn't suppport it.

>  device-types/blk/description.tex | 49 +++++++++++++++++++-------------
>  1 file changed, 30 insertions(+), 19 deletions(-)
> 
> diff --git a/device-types/blk/description.tex b/device-types/blk/description.tex
> index 3b3a4e7..3f80ab6 100644
> --- a/device-types/blk/description.tex
> +++ b/device-types/blk/description.tex
> @@ -67,12 +67,18 @@ \subsection{Feature bits}\label{sec:Device Types / Block Device / Feature bits}
>  	from this point on in the text.
>  
>  \item[VIRTIO_BLK_F_REQ_FLAGS (18)] Device can interpret the \field{flags}
> -    bitfield in the \field{virtio_blk_req} structure.
> +    bitfield in the \field{virtio_blk_req} and \field{virtio_blk_req_za}
> +    structure.
>  
>  \item[VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA (19)] Device supports the
>      VIRTIO_BLK_REQ_FLAG_OUT_FUA flag in the \field{flags} bitfield of the
>      \field{virtio_blk_req} structure for VIRTIO_BLK_T_OUT requests.
>  
> +\item[VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA (20)] Device supports the
> +    VIRTIO_BLK_REQ_FLAG_ZONE_APPEND_FUA flag in the \field{flags} bitfield of
> +    the \field{virtio_blk_req_za} structure for VIRTIO_BLK_T_ZONE_APPEND
> +    requests.

Please use bit 21 to avoid conflicting with with my proposed
VIRTIO_BLK_F_EXT_GET_ID flag.

Kevin


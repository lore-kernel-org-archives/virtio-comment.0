Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018988;
	b=ofFI3oVxjzTEhCDof4Aj2AZWkk78tPsIUQ+AS7rK0Uo34IgutZZ2zaLpb1rEqegJ6hkQ
	 OCnCSmGawNMxkaBGN6NhCptuji16a864Qo4wbQKH/Yp7eScFFhKplkN0LEF43PZQ1LXpp
	 h6Jx6w5L0eodJeAUEYfSNuhpVkSdYKm+7ul3vw8a/Jnv0QeVos4hNVJ7FYOQsHIjKKkAE
	 1CQY203m5qxbTetJ8O4Ff08eRhOL6JEEcUqneCrdrOGX+cTjUnmEBFoIWpkwPtZ7wmJjk
	 KWZoHcCikF1NHFWmr6eZde0aWuzt4jBuO8aypyi3N7QQnKHgPqrcN2gQoAIFHFzMzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018988;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=MDx5b6gyuSNnvchYlf2euKpQ9L5ZJDGqE70YTUa6cYM=;
	b=IzRo+79FPqjuPQwsckzGZIzNyBsl2sQdX8+WU3HrXCmO8J2LDyd8bWicRUdu03/Wjdj6
	 9DdqmU5dd4gXsaXdYgHbicyD66FwW6AlY2/APVqBCEHNOh1yzXS1BYHJtFbqfyDx3dz+E
	 uMiGqlkI5agB8yma8R4GhXEcHVWddXraBMyRYsazlesAqWRh4QOJkAMzB0TVC4AuZyG+F
	 Ngt7T3H5SG0QVrY0dxCWlFM73HgwdSIGuXd/eskyLspE/0q+CYdxGh6GXkl+FcIO9TWBp
	 tsX4U8vclpT29nrgyo6DtwE7GMKQ4HVszeL+/XvSXo44U9CKDe55jpRTs7zVmQAmggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DuGTWtkH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9106606A31A
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 19:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9106606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DuGTWtkH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797018986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MDx5b6gyuSNnvchYlf2euKpQ9L5ZJDGqE70YTUa6cYM=;
	b=DuGTWtkHqv32lJD1s+eAB6TB5DmZo8pc1w1vCHTJRKeY4/hSfb7r1DJHC+JkRL3Gq2De2+
	j+rQ4AJC6L+JNEjbWg5lWjOERL6gMtyeYG627F80hYQMCLZAvRrhLMjXxrdw08AbP6ECK8
	Mxv2AbOWAcvnPP9AeIn5foVdz98EZ6s=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-408-adfRYtPANXibmqrLwD7ang-1; Fri,
 11 Dec 2026 19:56:24 +0000
X-MC-Unique: adfRYtPANXibmqrLwD7ang-1
X-Mimecast-MFC-AGG-ID: adfRYtPANXibmqrLwD7ang_1797018983
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8A561195608C
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 19:56:23 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.48])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 862B0180047A;
	Fri, 11 Dec 2026 19:56:21 +0000 (UTC)
Date: Fri, 11 Dec 2026 20:56:18 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: virtio-comment@lists.linux.dev, rjones@redhat.com, mst@redhat.com,
	cohuck@redhat.com
Subject: Re: [PATCH 1/1] virtio-blk: Support extended device identifiers
Message-ID: <axxVYjeWbROCODD4@redhat.com>
References: <20261204093804.16684-1-kwolf@redhat.com>
 <20261204093804.16684-2-kwolf@redhat.com>
 <20261207205151.GA90549@shajnocz.csb>
 <axg7hJzoaaV8GiXM@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axg7hJzoaaV8GiXM@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cpee0OVu_V-H75JuLJqC7AnjpGI0SjsqOb3CSYYxKi0_1797018983
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 08.12.2026 um 18:16 hat Kevin Wolf geschrieben:
> Am 07.12.2026 um 21:51 hat Stefan Hajnoczi geschrieben:
> > > @@ -122,7 +126,9 @@ \subsection{Device configuration layout}\label{sec:Device Types / Block Device /
> > >          le32 max_write_zeroes_sectors;
> > >          le32 max_write_zeroes_seg;
> > >          u8 write_zeroes_may_unmap;
> > > -        u8 unused1[3];
> > > +        u8 serial_len;
> > > +        u8 device_id_len;
> > > +        u8 scsi_name_len;
> > 
> > Are these necessary? The driver can tell how long the string is either
> > by searching for the NUL terminator or by looking at struct
> > vring_used_elem's len field.
> 
> When I came up with length fields, it was for at least two reasons that
> I remember.
> 
> The first was that I was thinking of the actual identifier as having no
> length limit any more, so the driver wouldn't know how many bytes it has
> to query in GET_ID. With the practical limitation of u8 to 255 bytes,
> maybe just requiring the driver to always use a full 256 bytes buffer is
> reasonable enough, though. Linux uses a whole page anyway that stays
> only allocated for the query. The Windows driver currently reads
> directly into a permanently allocated 20 bytes buffer in
> ADAPTER_EXTENSION.
> 
> The other reason was that I thought drivers could decline the feature
> flag if they see that an identifier is longer than they can support. I'm
> not sure how important this is, but it would be a way to signal a
> problem to the hypervisor, which could then warn the user.
> 
> So I think we could do without it, but maybe it does have some value.

When we talked about this earlier this week you said that you don't
really mind either way, but you thought that the Linux driver doesn't
actually make use of the lengths.

I had a look at removing them today, but it turns out that the driver
does use them a lot. While for getting the actual strings, it would be
easy to avoid, deciding in the first place which identifiers exist and
should get a sysfs node at all is much simpler with the lengths in the
config space - virtblk_attrs_are_visible() would need to perform a
GET_ID request internally for each identifier type otherwise, just to
throw the string away.

So I decided to keep the lengths for v2 after all.

Kevin


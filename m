Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025207;
	b=Ifx9QsEh4wv2E6pSmI0NNJ7vc6B+MuRX7A65XIh7PRT0nceRgmDxYm7N+fulnc3GaZQ0
	 nIWpEj2imwXWl+XIGoz4CoueOurYrANv+2K+z9zTvuqWWRNjSVzX+gjdgS6dW4vNG0KtS
	 zwNTapzjCbmu/sZJvsr/TJTIFORrnOOXLoETMa9Wn6XhByGm8u1NTIIk/2iIxo3qb0pUr
	 uRNYre7OMjZM2VZ05DmIsTO/eMNyRastOimDtYl8XzY0ptoPXeEfeMP8IKf2QlYHkOOgZ
	 avzVfSMGTMrR99dGnMzKIc/fX7ePrtyWkdVX1G8vgG1fJL+wf9lwZKmmW9nG/yK9p6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025207;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=F57RpVBokZrJBcsN01OYeRtvOuwGs2RuQ/TRUg+o0bI=;
	b=It8H9eL8uH705e6+qIVne7fQtn8/ksv6pTXrpntq9hIw5om1tGZPAqVYHHPHYsZjCfnN
	 3dLnKxrNA94dJ8mWyknXWN0WWH41JUqurtjGMzsZLL1F5gBzrXxvkkCO+LmLbLsNTul9j
	 FROQQB6g0xzxbmqoxT4zuMZaGgDqxnXxLyntqD1n+yAEorK9A0QjTlSvKb0I35u3tTLwQ
	 89IkVVsx7l+rgjWOG6wspGqW7n9izu3gkWkLUfP3gStoSvaOYgwMfbG8dWPfpi9mx3qrd
	 DHcJc1RBEpGy7XoD+q7i0GgRJY53dGhkhtSjcOXWuqqO6E/Ez7E8uzJMyYHLn+wtZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="b/AywkVp";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5682606A31A
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5682606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b/AywkVp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797025205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F57RpVBokZrJBcsN01OYeRtvOuwGs2RuQ/TRUg+o0bI=;
	b=b/AywkVpcSARbxMmh2MW39zhsMIkAg8ag7qgU6IARm+d920FMzOtB7AALBH+amDi9Xmbu7
	6A38oyAXkVIHGwVyaWBx+UInhaybiMhrRjajfH17vYKubOnGha4NmYL/NPdL3Llk2DjwsN
	61Q19wCu1s/rpHbQoOFP/H1sgE5Z5QM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-381-IvNEf38eML6t6eZZyYTZrw-1; Fri,
 11 Dec 2026 21:40:03 +0000
X-MC-Unique: IvNEf38eML6t6eZZyYTZrw-1
X-Mimecast-MFC-AGG-ID: IvNEf38eML6t6eZZyYTZrw_1797025202
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A721F195608C
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:40:02 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 16F8330002C9;
	Fri, 11 Dec 2026 21:40:01 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:40:01 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: virtio-comment@lists.linux.dev, rjones@redhat.com, mst@redhat.com,
	cohuck@redhat.com
Subject: Re: [PATCH 1/1] virtio-blk: Support extended device identifiers
Message-ID: <20261211214001.GB813336@shajnocz.csb>
References: <20261204093804.16684-1-kwolf@redhat.com>
 <20261204093804.16684-2-kwolf@redhat.com>
 <20261207205151.GA90549@shajnocz.csb>
 <axg7hJzoaaV8GiXM@redhat.com>
 <axxVYjeWbROCODD4@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axxVYjeWbROCODD4@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ld9T84H7FBUgnQObeYTFRlTMwbNQMBk98g4ou3LT_Hg_1797025202
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 08:56:18PM +0100, Kevin Wolf wrote:
> Am 08.12.2026 um 18:16 hat Kevin Wolf geschrieben:
> > Am 07.12.2026 um 21:51 hat Stefan Hajnoczi geschrieben:
> > > > @@ -122,7 +126,9 @@ \subsection{Device configuration layout}\label{sec:Device Types / Block Device /
> > > >          le32 max_write_zeroes_sectors;
> > > >          le32 max_write_zeroes_seg;
> > > >          u8 write_zeroes_may_unmap;
> > > > -        u8 unused1[3];
> > > > +        u8 serial_len;
> > > > +        u8 device_id_len;
> > > > +        u8 scsi_name_len;
> > > 
> > > Are these necessary? The driver can tell how long the string is either
> > > by searching for the NUL terminator or by looking at struct
> > > vring_used_elem's len field.
> > 
> > When I came up with length fields, it was for at least two reasons that
> > I remember.
> > 
> > The first was that I was thinking of the actual identifier as having no
> > length limit any more, so the driver wouldn't know how many bytes it has
> > to query in GET_ID. With the practical limitation of u8 to 255 bytes,
> > maybe just requiring the driver to always use a full 256 bytes buffer is
> > reasonable enough, though. Linux uses a whole page anyway that stays
> > only allocated for the query. The Windows driver currently reads
> > directly into a permanently allocated 20 bytes buffer in
> > ADAPTER_EXTENSION.
> > 
> > The other reason was that I thought drivers could decline the feature
> > flag if they see that an identifier is longer than they can support. I'm
> > not sure how important this is, but it would be a way to signal a
> > problem to the hypervisor, which could then warn the user.
> > 
> > So I think we could do without it, but maybe it does have some value.
> 
> When we talked about this earlier this week you said that you don't
> really mind either way, but you thought that the Linux driver doesn't
> actually make use of the lengths.
> 
> I had a look at removing them today, but it turns out that the driver
> does use them a lot. While for getting the actual strings, it would be
> easy to avoid, deciding in the first place which identifiers exist and
> should get a sysfs node at all is much simpler with the lengths in the
> config space - virtblk_attrs_are_visible() would need to perform a
> GET_ID request internally for each identifier type otherwise, just to
> throw the string away.
> 
> So I decided to keep the lengths for v2 after all.

Sounds good.

Stefan


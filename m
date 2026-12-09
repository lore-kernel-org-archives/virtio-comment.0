Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851464;
	b=h9WsrOADBumgL011SoUMMWvhZTsVXQOk5NnguD+2dlLP5TJ3ToybYHuQI42ymC/mpWQh
	 AOJOIdu65DO5Kft5fcVo6HTS9iKerdG3ILChkfTjbaLu7nqvu8nbiniwil13/q4ZG+upT
	 aQmHwci4/VVwSxsDczTxEaxsxztHFnbl03sV4Bt8j1PpGKXUj7EH5+1w/5RE085NxW/Zp
	 j7CPW4m+QIl5vpKGo9bJZ6AIeM94V4BKwuBKKGukyY3tBvMyOriSRwatLoRUoxAvLrdiN
	 YnQqC66wZxYOOZqEzVqsuZ26tSrnGCaxieBVyEbKKTKbBupM6FOgIZ0cR1Zf4mIffEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851464;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=moNgdUcCmpz6T23A+zRVvd7VV/62ZDm+UAOcV3cxwPY=;
	b=1p68bAWBjTaa0QY3yanFi9/EScCKDvKtj8QKxV2e517/F14mdgJ0EF6SPOFlXfW1l+FQ
	 hl/SbK7waVFbQzv3o0GTWMVw8kO3BPT7/ivi/4N3KdAySR1bdmX/xVrPmpRBpUoIGdPAN
	 lqxgMb0q2kbYw0NEVWzL1tPdJiWXnVlqQ1iICTbeiOy6rDfk3MU+GvmDIMlC4UW4lgYvY
	 b+UXPxPafOZoOSzwbQUYRHq1JmLSugjhYlFmnJuK4GyGi3zAsqPAPAgbzF1YE2af6z23X
	 NfZPP3eLJ1bp+o6Fwcp51GqDxqVOLihiUKGaGPD/ayVfVZVfD9BYnMh3gdOGrBkPwkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ERib+8eU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8167D606A31A
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 21:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8167D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ERib+8eU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796851462;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=moNgdUcCmpz6T23A+zRVvd7VV/62ZDm+UAOcV3cxwPY=;
	b=ERib+8eUa3aQ8+3OaKfPT08vJN3RBJhEAshe9vROUZa0GchalvFl1a9QkZxTWF6Xfqyh3a
	oN5M5gdpRehqudkGqP09os3D+shtAxjyL0g8Ul9E47nTpmeXlafYG053MOfYx7FPlCwdnr
	p3SA5GhXXH7bbPyZHxmrwWjlZEV/eKo=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-214-4rl6AmZ-Nc2SzFppp7kmjQ-1; Wed, 9 Dec 2026 21:24:20 +0000
X-MC-Unique: 4rl6AmZ-Nc2SzFppp7kmjQ-1
X-Mimecast-MFC-AGG-ID: 4rl6AmZ-Nc2SzFppp7kmjQ_1796851459
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4dddb4066baso181434f8f.0
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 13:24:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851459; x=1797456259;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=moNgdUcCmpz6T23A+zRVvd7VV/62ZDm+UAOcV3cxwPY=;
        b=2P0ZnkCUfT4skwTMEs2fBHar4b4AOIlzw3rnIaZ94eeTeaBrd8UT2GEGqcQbcQLKif
         /bzblpTTm/oUSVyHPX2HQtAgH/JL0Gyy3h54BPtG8DlaNFKLBrg1+79ulCjiibkeu9Ij
         tt+Cq1ZwKF1mVxcqMggtC07JKZR53XtH2kmHLCYKipxBsIQUcO7L0fhob8t8rBUt5qmb
         tIv7w/MNYzMM0/vheinpKHI77xOFpN1243GsatmzbASOJ9l5l7fB56YJRB4tSAgnb1QO
         1MmkaBs0c7e6Ib9/+NyN1XgToBRi63r8GAaJNg2lP9FQs4T/+iRJ3SIxKTXxRuv2nl31
         RjvA==
X-Forwarded-Encrypted: i=1; AL+hErGpDTkUGgzBjNPGm/k4tkhO81WXg7miuQj4Y7grd6xhx1kVjHqQs6rtzqP1Ng92PnZgAEMtsG3rv1VWYs3NOw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MNGorxEQSckrOYYegDu6Iext3ZNKrXefdP7V/H1pns4t+dSdN
	U4MmcSdI0lHdUmKCes/KtAiY/RR8AJtbEQPfTOQRuqkSrUaEZR2y7xqeGvNe9K6yYUoFA6uznxx
	QYa0XG3IHmmKT5z1WIQcptouq553tIFM4hxmvy7P19aM9PCfRih6uXYguAnAER7zk3mZf
X-Gm-Gg: AZFdTZe9OwsDObwXOVGSnTyijM7KCQcO1sSRfUyiGtO62kazMIPtus3o004LbW+aeeF
	m8mkSezMpGenkskT4Vk894tOH+1tPmzTV0RvPB4gMjZdwnGJwpPjV2hg5NJi9irCeEn5RtyzkJ/
	7CuVS6iT7GNzlR5nkJpp+FlGLLkpAKG0SRJLFP2O2zSwOSkxN7dN90XNtT1Fb22JrJ8ZFXiiC5Z
	LFxkgNFCV1ReTIPS+jiYeL0RRmZGpxEZdnvRSjZZgwhuzf4B4OOT2+6o9IZknzbopPJCwWBZHR6
	AnTwmEPGdR5Egqu+iGW6Oz9iGgdnWZN/IWqyp9o2Quu0arUMarnPn33AM7A8/kDH5q75ppWYULy
	9zGvnc5SNXapqHKPaT213wDHA/sguchIQHLpZo37y
X-Received: by 2002:a05:600c:2314:b0:4bb:5e8a:7c9c with SMTP id 5b1f17b1804b1-4bc19da2c6emr9260585e9.7.1796851458863;
        Wed, 09 Dec 2026 13:24:18 -0800 (PST)
X-Received: by 2002:a05:600c:2314:b0:4bb:5e8a:7c9c with SMTP id 5b1f17b1804b1-4bc19da2c6emr9260235e9.7.1796851458219;
        Wed, 09 Dec 2026 13:24:18 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm8728370f8f.52.2026.12.09.13.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:24:17 -0800 (PST)
Date: Wed, 9 Dec 2026 16:24:14 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Peter Hilber <peter.hilber@oss.qualcomm.com>,
	virtio-comment@lists.linux.dev, Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Parav Pandit <parav@nvidia.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <20261209161251-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209211224.GB82825@shajnocz.csb>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: luV7w7quArli2xFCcOeZH1pdSwL97SW8LvfIJxH8IRE_1796851459
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > This series reserves device ID 52 for vendor-specific devices and adds a
> > minimal device specification for them, as suggested in the discussion
> > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > patch [1].
> > 
> > The Linux DCP display driver series [5], to be updated, is planned as
> > the first user. That driver is intended to be upstreamed.
> > 
> > As the device ID alone does not identify the interface of a
> > vendor-specific device, a driver is not selected based on the device ID
> > alone. Instead, a normative statement requires that the driver identify
> > the device by platform-specific means before setting the FEATURES_OK
> > status bit.
> > 
> > Requiring the identification only before FEATURES_OK allows for generic
> > code, such as the Linux virtio core, which currently resets the device
> > and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> > [4], the normative statement addresses the driver rather than the
> > platform, as the platform is not a conformance target.
> > 
> > This series does not define an in-band identification of
> > vendor-specific devices. Such an identification, e.g. a UUID in the
> > device configuration space, could be added later through a feature bit.
> 
> Why not add this right away? In the absence of an in-band identification
> mechanism there is a risk that out-of-band mechanisms could interfere
> with each other.
> While a virtio-pci device might use vendor-specific PCI
> capabilities as an out-of-band identification mechanism, virtio-mmio
> devices have fewer options for safe identification (e.g. without MMIO
> register accesses, which are not safe for probing an unknown device).
> 
> If the identification mechanism is out-of-band, what is the purpose of
> specifying the vendor-specific device ID in the VIRTIO spec at all? What
> I mean is that you can implement a vendor-specific PCI or MMIO device
> driver that internally reuses VIRTIO driver code without ever requiring
> a device ID at all. It uses a slightly different entry point to the
> VIRTIO driver code that bypasses the device/vendor ID dispatch that the
> VIRTIO driver code normally does.

I am even less enthusiastic about maintaining spec text for
the benefit of a vendor who decided to completely ignore
the spec and go it alone than I am about adding this ID
for that purpose.

The only reason I might support the ID is just to avoid
conflicts with specced devices.


> I'm not against the approach in this patch, but it's a middle ground
> between the an in-band identification mechanism and a completely
> out-of-band approach, so it would be helpful if you could explain why
> the approach in this patch should be chosen.

I agree the motivation for this is somewhat not well enough documented
here.


> > [1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
> > [2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
> > [3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
> > [4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
> > [5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
> > 
> > Peter Hilber (2):
> >   content: Reserve ID 52 for vendor-specific devices
> >   virtio-vendor: Add device specification
> > 
> >  conformance.tex                            | 12 ++++++++----
> >  content.tex                                |  3 +++
> >  device-types/vendor/description.tex        | 21 +++++++++++++++++++++
> >  device-types/vendor/device-conformance.tex |  4 ++++
> >  device-types/vendor/driver-conformance.tex |  7 +++++++
> >  5 files changed, 43 insertions(+), 4 deletions(-)
> >  create mode 100644 device-types/vendor/description.tex
> >  create mode 100644 device-types/vendor/device-conformance.tex
> >  create mode 100644 device-types/vendor/driver-conformance.tex
> > 
> > -- 
> > 2.53.0
> > 

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442755;
	b=0W9TIKnwOCFdBj3azhnSL1CZ5huWwCbJC9A9THTbiBuCsd6g9CePKw/s8Ndp4xnJi4Qa
	 bZ094TWOnZvjUHPNfTVAVeRfn6eixlXjeHzAxSB2BTt3Qn/Xe809QF6PYKA6FINi2hKBl
	 5AhQLxFJy9mLG/Q3mPuQop0DoPFvRWUvUKlNHqlQABNENDvCxMJNy8/RIaEjgMkq7toH2
	 M9D3uxgljzWsUct4bVgCmRepUZu0IgJCeo8q3dwk+wGA1NKbT1l1WQ2RzkfInrWHFBeWR
	 YQvJwR9EHZh1SEnP+zP1ZxdNSZJM2rhZ0gIsXrrUfOSidpYIpU5OuCTef84wa9Rb9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442755;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=2rjeo/mA0eyznlaEK0m5VfU6GUFwgjb1UQ6aiKbzCMA=;
	b=V54QlrJTH3wotEj5sZgQVtWWO55l/zxUTx/Qz2VRAuII9k/4Ykj/8FmHUB120yktEeEb
	 JJZLRaqCMhrWXVxIzur02rMcxMPEKmCo1nNrYnHuqOOVBPX2pL3wFzeMOjeAj1FC80hVC
	 1iysKRsQM4lyWq09ZZr9WWsBQiLituiXM/ckhHLy9cWWvugB5FoluMpYrmlOASbk0XddG
	 cvwfFgThfGddUnta6tZck8nUpZCMbvh5mFTxaCrZQV7kfUZlR+cEm4e3Jqd7lEsmwktSj
	 3faf6YGQ01XWhCQay4lj0102862imeKTtWF6b0hfZWaMJt8EbCTABhd4X9dUf1DixFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BBUMRRqO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D325A606A31D
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D325A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BBUMRRqO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797442753;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2rjeo/mA0eyznlaEK0m5VfU6GUFwgjb1UQ6aiKbzCMA=;
	b=BBUMRRqOuoAZKoXREE3o1z6oM6/P6y1YriMZHpQ4J2J6cfVEqeaueT7yvvqZqcLwky0yKx
	lcqVkea78COMQt6UP3+zNs2O4k3FjUqRVFo+6BecFgqIqvN8G22pBDIJS2Hq+GgyR8Xv+i
	y4aEZt1ouNYL6CQuAlzXoQdjUgoZRaA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-591-_Ze6xTxNN_mpr6h_u7dRxw-1; Wed, 16 Dec 2026 17:39:11 +0000
X-MC-Unique: _Ze6xTxNN_mpr6h_u7dRxw-1
X-Mimecast-MFC-AGG-ID: _Ze6xTxNN_mpr6h_u7dRxw_1797442751
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4903fc8537aso1794715f8f.0
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 09:39:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442751; x=1798047551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2rjeo/mA0eyznlaEK0m5VfU6GUFwgjb1UQ6aiKbzCMA=;
        b=IJyxJdqAC+3WWzkKwGsnuh6cYVL9xyCD3RxEBcJn3zA0A3z/KYsMZan/H5kOc0J/U9
         o2ktCT4a1vKf6NuoFS83Gwz97ZqzfbL805dQ0Jd7uw3oqtqbkH2DJ1yylBi830KGT8rV
         aPA3UReoT6WCu0NsT4JVMUP3J0qhsiVk6qLqZ6tINi2cI67WCfeswhKdIHYpyE3zBwzn
         3/K3ZepTOyYdVgVa1ovzo1CBF1hICaC+RvzHiE7EvJf5Ere7wsiLQMAP2ELJmNbdqWGq
         uGKOhFnjE/frM07uzZehEjAsYwOHe9HQ5SMySpAuPTbE+pO3QXUga5fzfUWJD/NxDW//
         wcIw==
X-Forwarded-Encrypted: i=1; AL+hErEg1/NapZxNxiE1tZsKMILG4ohgfUsluYZI7kyVRwwsgNsWAtzgwF97ki8Q4EOX55GsEhKMlpZO74hVLcgDxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcjFCxj69sE7IX+i9G2YFXwpIAPpeitUMlNc3oN5UDXIe/uOK0
	KsUDa5t8JXIQN4/H8Mg5wzla+8sP6cflKyUdax/z+EvyDYxlCiP5KY2CfaWom3AmSne2GwzbAnu
	i6rlq0G1I+U2trOxauRycn4rfyH4u7N6oMnUJdONcciZ01+SiGM47n9GMVNjpzN32Ks6+
X-Gm-Gg: AZFdTZcZXYke0KwexbgobTP0vwAEEsmz0RFtMu5cKm9elr+DE56bXxtcAnC0oqqzBtr
	BC/lP21JiPtIJWvOQvJ+WfJk8qwiWFFaLhtOiP6MX3zXAP85mN2OZJt2F1wbN8zYuEZR4UJp7+y
	qUUPiuGjddDVAwd8UKfvgVSw2A8s2KZWy7LFFJURvBBazjz4/Ryl6Noo0AfOF9IcnU6UGut2nhD
	4bzvb+RqPJx+jkbNgbQW03wqMJhYU4fZH7lttDwGeCFy7V1FEJswMwa1t5Z0H9vye6lqZwZyClp
	cDxgeVte7pG21Q0Oh7zwTh/72TL9AEEyu5hJ5+XdpmqRTpUOIn8DrNzad5ZJe/3QFbwv0rVcvNm
	7rccU2PHfvtZc7in0cuMQXTmE9F+rytnW3LBUcnLWfr/xiKYhWNX/
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bd92d0cdecmr67820595e9.11.1797442750485;
        Wed, 16 Dec 2026 09:39:10 -0800 (PST)
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bd92d0cdecmr67820025e9.11.1797442749963;
        Wed, 16 Dec 2026 09:39:09 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm135554315e9.3.2026.12.16.09.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:39:09 -0800 (PST)
Date: Wed, 16 Dec 2026 12:39:06 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, virtio-comment@lists.linux.dev,
	Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Parav Pandit <parav@nvidia.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <20261216123744-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261216111340-mutt-send-email-mst@kernel.org>
 <ayK-fcqdGCiu-Xgp@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <ayK-fcqdGCiu-Xgp@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -8r4kVEq0pSjz3EUIssoTvPWGzx0C6ldVNk5UaBdLiE_1797442751
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 05:54:02PM +0100, Peter Hilber wrote:
> On Wed, Dec 16, 2026 at 11:15:33AM -0500, Michael S. Tsirkin wrote:
> > On Wed, Dec 16, 2026 at 04:40:36PM +0100, Peter Hilber wrote:
> > > On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
> > > > On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> > > > > On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > > > > > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > > > > > I'm not against the approach in this patch, but it's a middle ground
> > > > > > between the an in-band identification mechanism and a completely
> > > > > > out-of-band approach, so it would be helpful if you could explain why
> > > > > > the approach in this patch should be chosen.
> > > > > > 
> > > > > 
> > > > > The original intent was to keep open the possibility of using a UUID in
> > > > > the configuration space for identification. But as written above, I
> > > > > think it might be more acceptable to use only existing in-band
> > > > > information, the Subsystem Vendor ID.
> > > > 
> > > > I'm glad you're investigating in-band options. That is where I hope this
> > > > will land. IMO the advantage of in-band identification is that it
> > > > eliminates the risk of problems when multiple vendor-specific devices
> > > > have their own probing mechanisms, which may not play well with each
> > > > other. It would be nice to have a standardized way of doing that.
> > > > 
> > > > Stefan
> > > > 
> > > 
> > > I can add requirements on exposing and matching the Subsystem Vendor ID
> > > for the MMIO and PCI transports (where the ID exists), assuming that is
> > > not considered too prescriptive on the "platform specific" behavior.
> > 
> > We can ask them not to bind to the generic id, at least.
> > And explain this is to help multiple experimental drivers
> > to coexist.
> 
> OK, the driver SHOULD NOT bind to the device irrespective of the vendor
> ID.

and MUST NOT bind to 0x1AF4

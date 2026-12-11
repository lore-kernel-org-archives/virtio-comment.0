Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025130;
	b=rGBjNMV5Or5SbO+h/vQ04u0BUkj5mkasxjCBLONbdbVzTLE+Z1XYsmax37YDuEYB8jF/
	 ZHFDEwwETUWuF2orcmTAJM6HmVDHCxF8wzz2TBMfj6aTN8mJYjhpjo96Z7ImSEN7SrERR
	 d1GwCMvHX3wvZ3mN/iEmmd/fO4bGzT507px+Y4j1tZrnMCc5BBlqNqlxyrDrHmU1GGCcQ
	 JU7aFUD+r9Agd/kfZjQJAF7zuWXGCwsWoiaDcfeve6SM11dsZDfhkUWh7A6oy9et3r9Mw
	 SVdF2G7Ux0PRcJ3qgjDlpBF4aqlg7hvLJMgXIGGuTyIPM2ycvqR9b0+1l8p708eIKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025130;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=dd0SOYiyE1oX3nX/12byb27yaZ8w4fupzA3cf8iDHy4=;
	b=sqRBU63mqXX88XpUSsilzdMFpKl20AnvdM6HeN7c3ubiRqkJTAC4EnhaKuapBXo9WCaR
	 jbkZ2bV5GYVCT/q2UFYGwjOJWFuGhklqiVkYHUUIX2cOCd2GHtHoQd3JwM8usCwiisCSu
	 qcxsaiqeIQKOkmTTukx0ntjI6tpGVhSjPvC1FT5InnaH+Q4MphQ01SkW82xYv8k6Q3hRL
	 YXiTs9d33R2XXw0nCnbixRyk3+D14lLa7uRF1kMO6QOZ/0/7EVyb48jf7t+nmzxiSE6dm
	 SM41HV/Q9zlI0oYHpM2pu6WWSi8vA3no0QDvwacg5bHrKRr2awmgw6fs9GiuxDzi1Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JO7stcIx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BA3606A686
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 21:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BA3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JO7stcIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797025129;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dd0SOYiyE1oX3nX/12byb27yaZ8w4fupzA3cf8iDHy4=;
	b=JO7stcIx1FoIw9VdOyaIrYmeZyUZsPH5AEMdg1K4oMv8/Ye6QIAWkQqZg4TQkbkxJJtp1F
	Vg2ln8LKAbcb8XViEC3SEfe0J6w7yBC5qAXks8SBUBKV+hMGxLILUwi3KWKjKwSL2oVWEi
	nMBIONQ4N2O9d9c2YHVezx4tlWBM8jU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-106-JZKoVFDwMOWNSXIIYp-RJQ-1; Fri,
 11 Dec 2026 21:38:45 +0000
X-MC-Unique: JZKoVFDwMOWNSXIIYp-RJQ-1
X-Mimecast-MFC-AGG-ID: JZKoVFDwMOWNSXIIYp-RJQ_1797025123
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 49594195608B;
	Fri, 11 Dec 2026 21:38:43 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7065330002C9;
	Fri, 11 Dec 2026 21:38:42 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:38:41 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: virtio-comment@lists.linux.dev, "Michael S . Tsirkin" <mst@redhat.com>,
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
Message-ID: <20261211213841.GA813336@shajnocz.csb>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jsZ9zSxbTOYan9UJpuB-QHe_FQ0lSGCLC1wQ7KXEZzQ_1797025123
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
> On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
> > On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > I'm not against the approach in this patch, but it's a middle ground
> > between the an in-band identification mechanism and a completely
> > out-of-band approach, so it would be helpful if you could explain why
> > the approach in this patch should be chosen.
> > 
> 
> The original intent was to keep open the possibility of using a UUID in
> the configuration space for identification. But as written above, I
> think it might be more acceptable to use only existing in-band
> information, the Subsystem Vendor ID.

I'm glad you're investigating in-band options. That is where I hope this
will land. IMO the advantage of in-band identification is that it
eliminates the risk of problems when multiple vendor-specific devices
have their own probing mechanisms, which may not play well with each
other. It would be nice to have a standardized way of doing that.

Stefan


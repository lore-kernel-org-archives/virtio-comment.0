Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344390;
	b=MV6fM1KGgBRrh83nZ3LK6JuEx8t6qaBtIKuvyf3BT6eBVyjTLMT+Z0xDZhwSPoE4TfPa
	 lYnPgpB/tg8zqmiAHfoBpuoBymx+r9tDEnm2cLUcUF9SQTSVno/tV8SnHQEPecN20+y70
	 SvUEHWYxWbUen9PTr1qRjMslScVFmffoU6V0kYLEyA65GhunpKUbt97vObdxi2wuTsaTT
	 z76Itd4bGMWiqUkpC25+NVtLo3eafRWcAzcroLKnB9fMWQR6p07YsjFJqFsg7zaDYunDw
	 keJOBnEwxCXfo6z7ojIRLR8oV6+39GxBE66NfudY6rkpw4Y0WVsmH5/BnCGQtkcSv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344390;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=j3L5olmlPosNUKA91cMpmWq5w3aAKC8n1IzXn4g9fjU=;
	b=JGTUs/kmvOX5Bjb2qXxqf1OaYxVKGsrg6yHLhvDy+r0REOybPn1EinkC0SMcUpwEYJhc
	 xr0CAVzlItgoiWVFVJwRDeOLEBcOgNTZ3g02kTptwyK+v4sPsFkxf9mV1hqxzYGuV433X
	 4EeR/ElWL5L74dMGyRZnPcCMY+F+WqOFwIIxJoGiCClieC/7XV0wm2PTkvphceWqfEZXe
	 5cZ/AwutwPT5XhUrl3fx/aEEhVsWgpwFLilB0MgKPTpL5WjbAtDlJRuO+BD3UatLONvnj
	 8tkM5vutRL3fVRXHOfy5KyFKqgD9b4YhZZZyLOMn0oApG+elb+M1Hz/aQbUgThR4iOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WOECnkL/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81E5606A338
	for <virtio-comment@lists.linux.dev>; Tue, 15 Dec 2026 14:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81E5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WOECnkL/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797344388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j3L5olmlPosNUKA91cMpmWq5w3aAKC8n1IzXn4g9fjU=;
	b=WOECnkL/uhuvNZPmzwVFWGreDhgJy4012YMFy4QimQTTs24L4TonDl8eRkVF9rdQlIwRzN
	rA7zDHt4jur/w5rkpscs27AICwnDnzRyozLpvXZUQK3ti361kNMUEo5DE+YH8r9Nc1JlN6
	IG+dJm89LJhjFuYmAcr9IMQIA0aRjIE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-191-nc-DbwrSO9yzhNjcyvDkvQ-1; Tue,
 15 Dec 2026 14:19:46 +0000
X-MC-Unique: nc-DbwrSO9yzhNjcyvDkvQ-1
X-Mimecast-MFC-AGG-ID: nc-DbwrSO9yzhNjcyvDkvQ_1797344385
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7DA1C19560B5;
	Tue, 15 Dec 2026 14:19:45 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1E52718004FF;
	Tue, 15 Dec 2026 14:19:44 +0000 (UTC)
Date: Tue, 15 Dec 2026 09:19:43 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: virtio-comment@lists.linux.dev, hattorij@google.com,
	Keiichi Watanabe <keiichiw@google.com>
Subject: Re: [PATCH] split-ring: fix inverted empty-ring checks in receiving
 used buffers note
Message-ID: <20261215141943.GA1161930@shajnocz.csb>
References: <20261120192838.1171099-1-keiichiw@google.com>
 <20261124203511.GC1934447@shajnocz.csb>
 <CANb2CJFYZhUpf-8BnSYSfJg_GyoqrvYOq8vyMUhx1AmOdAgFYw@mail.gmail.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CANb2CJFYZhUpf-8BnSYSfJg_GyoqrvYOq8vyMUhx1AmOdAgFYw@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: krLmQ01z-9NAUQRv-ybPFefh5KnAlQaILhUAQcfUxF8_1797344385
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 04:33:38PM -0600, Keiichi Watanabe wrote:
> Thanks! Could you please open a voting ballot for these changes?
> 
> Fixes: https://github.com/oasis-tcs/virtio-spec/issues/254
> 
> 
> On Tue, Nov 24, 2026 at 2:35 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
> 
> > On Fri, Nov 20, 2026 at 01:28:38PM -0600, Keiichi Watanabe wrote:
> > > In the Receiving Used Buffers From The Device polling example, both
> > > comparisons check `vq->last_seen_used != le16_to_cpu(virtq->used.idx)`
> > > instead of `==`. When unconsumed used buffers are present
> > > (`last_seen_used != used->idx`), the loop immediately enables
> > > notifications and breaks without processing any buffer; when the used
> > > ring is empty (`last_seen_used == used->idx`), the loop skips the
> > > re-enable/break block and reads past `used->idx`. The snippet also
> > > mixes `virtq->used.idx` with `virtq.used->ring[...]` and omits the `&`
> > > address-of operator when initializing `struct virtq_used_elem *e`.
> > >
> > > Replace both `!=` checks with `==`, use consistent `virtq->used->`
> > > member access, and take the address `&virtq->used->ring[...]`.
> > >
> > > Signed-off-by: Keiichi Watanabe <keiichiw@google.com>
> > > ---
> > >  split-ring.tex | 6 +++---
> > >  1 file changed, 3 insertions(+), 3 deletions(-)
> >
> > Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
> >
> >


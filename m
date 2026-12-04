Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378069;
	b=YfB5EJ5Nr6UxTUujrqYBQSedmPHvr2zYuoB24Ed5YIvJVLNqx7XufWiclzBBtr01K9Fo
	 nQPxJNJulI6Ne7UbzSI94OgsiG9SY7Ew3/UCxGkQITAuesr4nwEWpwXTK/DHGlNTc9whE
	 16DdSfSI0e1nnksDxeAHLTUYxGoH9ggFp9xgZk9e9mJ8LFpVMU3MQeG2+VxWgpR3o7zqp
	 qXZpW+YiwVh5rKaosUtIySupUKUXfWnnztyENjhK6CTOQOXZSOO5GQcbHi0YzCLGQngF3
	 KxYt0NiDx8sw98qj8oQLK0roabzjHEEO1DI86MPMbu2wcKGz5/7T0MTCEgkOMz2nJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378069;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:User-Agent:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=bqhawIwg5E+LvIi31QyCqmKuIh3VPx1bG4IOhd1R69Y=;
	b=amn4wgAqRbTsuIAKY73Jun1Odnx0FJANDYQ4wxJdRnOa6DHTI29WhZ2nGB7hzNM/4Bl8
	 7jqEqv1YWdeRte6DljRIQJ0OqkwEBLUn1DhwA1yV2M1ErkSn3LuyE9dpRQtLKMAnNLKyv
	 kwSju/JeJLp0s4qNvoRJlomeHQafhlZinyJN/FW3oEXlhzAJt7/3Doz1yzjJXF838L8hQ
	 Fw2Zl/x4hN/r7IXpHBpWuGIPBVYfaS6kf1EhyTPq9OJlQ8x+Yv9BrTPGpP+uaSjPxA4Y6
	 Mn8mDnxhYBr+5eUtGd2Qb8gY7DkvD0CWJvuvoUV5FgK0rmF8BliaPopbghmjZJ2rq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FLQSQMmN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D56606A322
	for <virtio-comment@lists.linux.dev>; Fri,  4 Dec 2026 09:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FLQSQMmN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796378067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bqhawIwg5E+LvIi31QyCqmKuIh3VPx1bG4IOhd1R69Y=;
	b=FLQSQMmNiSCpn5sEaPCxFaejSqmtedtjaLqPR7xX2ETX10qPmdxyeHK4I92q0jKA99jrgF
	3IYZykhEauuZVZTTB3Gme9QNea5sbFfu1ITf25dmbDW/ALQv/iag5L3AAqWjOTweegwYr1
	8kkwh6re+6+OKIRQv68PGg79za11DKs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-232-dfpuGYTwM9WJKxetACVlHA-1; Fri,
 4 Dec 2026 09:54:25 +0000
X-MC-Unique: dfpuGYTwM9WJKxetACVlHA-1
X-Mimecast-MFC-AGG-ID: dfpuGYTwM9WJKxetACVlHA_1796378064
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7CAEB192EF53
	for <virtio-comment@lists.linux.dev>; Fri,  4 Dec 2026 09:54:24 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 646EA1954231;
	Fri,  4 Dec 2026 09:54:23 +0000 (UTC)
Date: Fri, 4 Dec 2026 09:54:22 +0000
From: "Richard W.M. Jones" <rjones@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: virtio-comment@lists.linux.dev, stefanha@redhat.com, mst@redhat.com,
	cohuck@redhat.com, Arpit Tolani <atolani@redhat.com>
Subject: Re: [PATCH 0/1] virtio-blk: Support extended device identifiers
Message-ID: <20261204095035.GU1433@redhat.com>
References: <20261204093804.16684-1-kwolf@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204093804.16684-1-kwolf@redhat.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3paKzaqFPfMOFGHDwQH-XLbAb5ImjdRCQ9G7Hzg03gE_1796378064
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

(Adding Arpit Tolani who is leading our customer interactions on
this issue.)

On Fri, Dec 04, 2026 at 10:38:03AM +0100, Kevin Wolf wrote:
> A while ago, Richard Jones proposed a spec change to increase the length
> of the virtio-blk device identifier. He since abandoned that series, but
> the requirement to be able to convert VMs from a disk type that supports
> longer serials to virtio-blk still exists. At the same time, discussions
> around the topic have revealed that people also would have good use for
> additional identifiers such as a WWID, or that they would consider an
> additional longer identifier safer than extending the existing serial.
> 
> While I believe that extending the length of the existing serial is the
> best way forward in most use cases for the original problem (and in
> particular for new VMs), this proposal enables additional identifier
> types, too, so that cases that need something else are still covered.
> 
> A prototype implementation for Linux and QEMU can be found at:
> 
>     https://gitlab.com/kmwolf/linux/-/commits/virtio-blk-serial
>     https://gitlab.com/kmwolf/qemu/-/commits/virtio-blk-serial
> 
> I'm planning to send these patches to the respective mailing lists after
> polishing them a bit more, unless of course this discussion results in
> major objections before then.
> 
> Kevin Wolf (1):
>   virtio-blk: Support extended device identifiers
> 
>  device-types/blk/description.tex | 80 ++++++++++++++++++++++++++++++--
>  1 file changed, 75 insertions(+), 5 deletions(-)
> 
> -- 
> 2.56.1

-- 
Richard Jones, Virtualization Group, Red Hat http://people.redhat.com/~rjones
Read my programming and virtualization blog: http://rwmj.wordpress.com
Fedora Windows cross-compiler. Compile Windows programs, test, and
build Windows installers. Over 100 libraries supported.
http://fedoraproject.org/wiki/MinGW


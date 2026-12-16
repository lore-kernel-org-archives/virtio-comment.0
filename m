Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452899;
	b=kae6rxqh19v9OyebbVRzsj6whFGi1plbmBES9JRN/8MlTjYuF6CEJlO0YxvvDBbNy6iW
	 QArlMlLrBbJjegUbUy0ySrazyVejKr+6cA4Yu0V3QFjSadqAVKQNopTJ9WBzCEdrkF6RV
	 /BVJO14AWUOaVHIWvmIDfU/Y4O1mpv2z8KPH6qOINdtV8zGA/sEOuqp3ZCe+6XU0VyPSU
	 fkhXsgZ9dwb5zg9CwYdOeIXGOTKOOmXsaANBqGPfHGUoU3nCBBftpmo3eV8I6xQ/Obfxy
	 Fpytg3nYHetpXcBzHS6lyyblaO8KRvT6175VjydVWNvznkDCYL6TAWAOF7aSIxKZ8Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452899;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=iYtiHyXq8MAQwvXPIPBeIhdniLTwtnwQCjEw3lzo/yY=;
	b=NS7JQsRV0hbeTb4DgFTMMhoc5+QGQmDyy+ESam7UQmeYpR4rY5ceqX4EYcP9/F46tbWv
	 YXTgvSCC4ph4WsZOUWiWt675tWWmDuBnnL6YeKjai4Ug7jbnEsHaIDW9bb4H79FGzhej1
	 gbzVepq5KGmq85/kAz/ZSSmb6J7Uynu74nFFDoSYPgqlzXX9vZWoDbIxh+QFoGMU8sXPJ
	 GgG2i7e+lbKSojjN89BfKCnxa9Qg1Y+Fcy4LxPXr199VHgPkaiKoWzzMykxxHFfcAl1jQ
	 rTJHmfJm0iqbXuz36itvi+Ua/re9n0jD6PeY27oMW71a7VautMZ6koWj/muQVkUNWkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PlmkgrU8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95531606A324
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 20:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95531606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PlmkgrU8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797452896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=iYtiHyXq8MAQwvXPIPBeIhdniLTwtnwQCjEw3lzo/yY=;
	b=PlmkgrU811z3cj79bg44MaPrQZjWwv0OZc4UKjxxW45E/e4Nbg3Ni3+CecwzTnsOihcCQ0
	1Kmqf7EZu4/ubRn5xrpoQcfShC/92/3Kvn/uMqP91nmU9UPhAOvyrsIg32aUqw4wljaxDm
	VGQLqor0Ai1iEdXg+kaET5NscRqV4nY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-81-rrJ1O2_hPWeWTDjx5OTdsA-1; Wed,
 16 Dec 2026 20:28:12 +0000
X-MC-Unique: rrJ1O2_hPWeWTDjx5OTdsA-1
X-Mimecast-MFC-AGG-ID: rrJ1O2_hPWeWTDjx5OTdsA_1797452891
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C57819560A0;
	Wed, 16 Dec 2026 20:28:11 +0000 (UTC)
Received: from merkur.redhat.com (unknown [10.44.32.31])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6F37D1800286;
	Wed, 16 Dec 2026 20:28:07 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: virtio-comment@lists.linux.dev
Cc: kwolf@redhat.com,
	hreitz@redhat.com,
	stefanha@redhat.com,
	mst@redhat.com,
	cohuck@redhat.com,
	rjones@redhat.com,
	afishman@redhat.com,
	atolani@redhat.com,
	manos.pitsidianakis@linaro.org,
	borntraeger@linux.ibm.com,
	pkrempa@redhat.com
Subject: [PATCH v2 0/1] virtio-blk: Support extended device identifiers
Date: Wed, 16 Dec 2026 21:28:00 +0100
Message-ID: <20261216202801.131054-1-kwolf@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tJmVS0N1jlpOVWrzpRWxeaVcfLegtfHtEwK5chUeOrg_1797452891
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A while ago, Richard Jones proposed a spec change to increase the length
of the virtio-blk device identifier. He since abandoned that series, but
the requirement to be able to convert VMs from a disk type that supports
longer serials to virtio-blk still exists. At the same time, discussions
around the topic have revealed that people also would have good use for
additional identifiers such as a WWID, or that they would consider an
additional longer identifier safer than extending the existing serial.

While I believe that extending the length of the existing serial is the
best way forward in most use cases for the original problem (and in
particular for new VMs), this proposal enables additional identifier
types, too, so that cases that need something else are still covered.

A prototype implementation for Linux and QEMU can be found at:

    https://gitlab.com/kmwolf/linux/-/commits/virtio-blk-serial
    https://gitlab.com/kmwolf/qemu/-/commits/virtio-blk-serial

I already sent an RFC series for QEMU to implement the changes, and am
planning to send them to the respective Linux mailing lists soon.

v2 changes:
- Improved the commit message [Stefan]
- Fixed missing \field formatting [Manos]
- Added data length requirement for the driver for the case with
  VIRTIO_BLK_F_EXT_GET_ID enabled [Manos]

Kevin Wolf (1):
  virtio-blk: Support extended device identifiers

 device-types/blk/description.tex | 81 ++++++++++++++++++++++++++++++--
 1 file changed, 76 insertions(+), 5 deletions(-)

-- 
2.56.1


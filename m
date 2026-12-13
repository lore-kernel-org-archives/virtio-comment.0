Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171788;
	b=ts5dM9EAVff7knRZ426miI6+M/r2QaHBOyupSkvdbg/23ySoSM/rkZjc4nAXG0QjldWc
	 pnSRtg1r8JYm+FaFVnaTdyA2q4W0VrtaN5dl1TxHJuNrxh7Lx9bLPlffAAhdrKxpZ8a6D
	 XDTPU6h4zR6pbjLSmwcUBIa1nGSZyfykuZCgWGvA2/7jQnhDAXSZuDwqzaQXGbltXdElD
	 EHFDN+Tl2eLYxIEuh5PNf3vYENgdhC+NmuEpAC4aIieG742rrc7JwUkOxah9+lvpB7EXS
	 xO31abJYDiUh5HNpgVAm8+SJEAw8HJEGD758GmTCgiFk52L3YYWUKiSH4MMbOc0Uiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171788;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=B2zh8VCt7VDTqNmrgnauVUn0WXu3boo1xNN+Z0BbrVM=;
	b=1167v7KEiZjJBaKjpUnmJh98m9NqfUHeThEske14VsCTMFtu890x1hQwLTPbOp457DUO
	 7zaPfGALRePdesaS9AqTl5DACb8vLf7qNjiiUMGcfIvLA4CkJqIO/mxJiU2kb6M5rz3oN
	 4gZzH9zGbhzFm5ia5g5Re0VkbRIKwzp8y1mvgpRto+I2S/1LtHj38eyjDU0KhHbBlTx/K
	 cU7nLPlKJH+hjPn2xcZMbRlx9PLsppy4h6gs1c8ynTbP5l49Uo/+4iJZBGgBPfC1Ovl4U
	 WL7DcChHPrSyVGX9D15MQNi58XJbyVnoOg0UHpixTqomaQLZ0YsDUCjl14TrHrGYLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MOHQtRgf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DAE606A692
	for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 14:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DAE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MOHQtRgf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797171786;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B2zh8VCt7VDTqNmrgnauVUn0WXu3boo1xNN+Z0BbrVM=;
	b=MOHQtRgfPMpXXrDn/91G+v3cJSq4RSmgIULnsL2uiu7ij7zmMCknwqoTHH1Db9UhG1p2w+
	7ZMBEO+mtKI7P3/77c0yYQ9p7NVvx9k4fwdhQABX6c3e71fV8E0825UocyJXaeE9+4GUa3
	7+pvxEu+dB53qgx+IBlRvbp/EiI2v/0=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-430CZBZPNvSri56Yh1RB7w-1; Sun, 13 Dec 2026 14:23:04 +0000
X-MC-Unique: 430CZBZPNvSri56Yh1RB7w-1
X-Mimecast-MFC-AGG-ID: 430CZBZPNvSri56Yh1RB7w_1797171783
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc2a904758so20248685e9.2
        for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 06:23:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171783; x=1797776583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2zh8VCt7VDTqNmrgnauVUn0WXu3boo1xNN+Z0BbrVM=;
        b=LbpTXwApU3fTQGKOYYZ5y0dzIB3lym7Y4yMbNZSyQRmFyNdaTT+oKZM2WsDyuB2H14
         fVtjhpfNEtglhB8dOYzSZfwFFUgUsrueGveUcg5D4UQ75YSfr3Xih6r5zllmb/Kzm2ob
         BhNa7BHov5EMnITKFeVspZteYpRdQosE4dpttmYA4PcYTElYstGjiqkxH0qA1zGoZJXW
         +jfAo8EsAAzMhv13WVLFxOIReh5CGpoLCMo+ZKKflNS7YqTJUGtztzjnQRfy1ktK5Vpd
         CJej0WlAqsDUX98do5SVKIQPAtwdCF+swn1xfwveuWwZjrwPcOGbS3KO+gsJ+nKM9UML
         EABQ==
X-Gm-Message-State: APuU4Z+XmHxnCaqPx06WVvPg5/Bmn2PPIsDIHxA7J8Th7XN51Fvysn9t
	P1lGKOdN0CBWrF21m7NjSFvr5J8L464JVK8hirwaB23iSTqOboeXjKbSkdenTaFUCogW6kxPCC9
	p19d3lqc4rrE2UJoOmUAzHArj1I47otibDT0Us0dUuwv+FgH343yAy4DPvUl69jdb5izC
X-Gm-Gg: AZFdTZfUrkWuiMp/IBFto7ySgJ3Re+L+v8e1qWODM1cJypBu8vLum5LoCvVkTuqSLs3
	wp13hBQTiU9RpdwC+qUfzpLKG1++UxIUZOdBZN/hXqg9I0LgLwaGh5kyMKbUG/WVlfWq62GTZ1S
	1hFX7bxOleKvcuC04w/je7NJ1RTCajdV+80FY1J10US8S7Rwxe76wIz4MDURX3Jr+Bh4P60jC8n
	R72cNTFoc+hXeJIk9IykBXf0PW8h70rIQVORG+NpsEPRdDM4X36fAdnDfMXJYSMNyKyHlUZhGpc
	HWl+0DaEEjh8r/x/pyHolnIW5sxonXKrcYf6K9d7zIRPefQzM2bx+r/svSbmVe/Kv72yKEk636S
	bhE2Mhi3PGhYzqhxuMqZh1tHAXqWbG1qH289otn2DWA==
X-Received: by 2002:a05:600c:6207:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc34d84210mr72883795e9.25.1797171783251;
        Sun, 13 Dec 2026 06:23:03 -0800 (PST)
X-Received: by 2002:a05:600c:6207:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc34d84210mr72883455e9.25.1797171782669;
        Sun, 13 Dec 2026 06:23:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm4389447f8f.21.2026.12.13.06.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:23:01 -0800 (PST)
Date: Sun, 13 Dec 2026 09:22:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: virtio-comment@lists.linux.dev, rjones@redhat.com, stefanha@redhat.com,
	cohuck@redhat.com, Alex Fishman <afishman@redhat.com>
Subject: Re: [PATCH 0/1] virtio-blk: Support extended device identifiers
Message-ID: <20261213092226-mutt-send-email-mst@kernel.org>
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
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: waC4qMZgSythCB3mykKVP_DDnq2qBa0CW_34epTH6zs_1797171783
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Cc Alex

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

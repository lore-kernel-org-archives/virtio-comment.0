Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250222;
	b=TPRRSEL2GPe0HE9vfNnjert1i3u9RxClyBAHzKo3x/8zmIFKSBuAXIERhigK/8iXtTVU
	 5AGGmbQshmf+qY2g+eaIi1azyYLEngECaSGeZBaIelbuvWdt9N7fMNK50yrZa52R+w44N
	 /MKH/QqTDbWWFjq8T3IL82UaSa/AvY9mXnObdun2VDSN1XYXNlmKGP3euWJ47BPgVe2eA
	 Crb5k8JR7o+MJbjLN8u2NmZW+MFkYoIGPdN9wdrwWnmnvfAS8quygMdWaftYUbcQGLnGL
	 iZY7qsDdJbiz68W3OOuJuWdqWFJBQQ20YQ0h9yfQkDOW03AxwyBm5X9RMB15tOu7eCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250222;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NkiqKbcBdTXAAxSUxwGTV/Zj0GREbNA5FeGn8U0rrJI=;
	b=TFTpvWo5uZGE2AXwj9x4lAGT+v1CKnjMH/vrYcnFvYyudEWZMnbBskn2qJm/IaYyL6JF
	 j0J1ed7pxTWKE8YsCm66EntaFjlOQ9CAP70Cvht4MDAC23vi2O5b3WdiJp/f3lVo2FuKx
	 9bBlcajK8ci+RrJqL6dBIF3YSiKKLaVadUYEEbI+J+MWNaDmJEZTjMYzLIMtZwU12GEDW
	 EUVsZIsTXEqtDoWPNJfpAfsapWYbBXWe0vLMjtUTMVHdiigqoDE30XirjUQit3GbcU1tX
	 GbK7odCWMqY1RpM72dI8kdfgv3xxcLO0tPlzELKZv4J6ET8LHRNBqc0/Y9h7VrfsPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=DmpO0HT2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=k9h+EVMr;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A40606A31D
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 12:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=DmpO0HT2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=k9h+EVMr
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 02044EC027E
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 07:10:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 07:10:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797250220; x=1797336620; bh=NkiqKbcBdT
	XAAxSUxwGTV/Zj0GREbNA5FeGn8U0rrJI=; b=DmpO0HT2GXkFgURqF0ZThxoCC9
	OYcG3xNORsi7mdz+AWw6+cqTEmzNOITxDUftFvSRnkm+zpBDbqIvT0bHbA2M3L+i
	dSUaBBOBOO02M3WwY9PHbfPOfok9nFTlSTqH4l8gCnwY77/uxW0SJvWOOPdNHDwX
	5lDthv5MBMK5txKK2WrbXVDTdU2A9iqL1Ki22f4HyGzCD0jLaP5JRgie3A1zUDFG
	QHnaO9VsZhpskS83KK6qN/44T47LVvmN2gmpN0XG1FKmKSg/tUN3t0syWV9vo5lH
	PcSCBhSk6qTbx8kJSfa5/YUQGq5ZYnN26ubtfOJeSzYNUOJD/QpGfn+pwQmg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797250220; x=
	1797336620; bh=NkiqKbcBdTXAAxSUxwGTV/Zj0GREbNA5FeGn8U0rrJI=; b=k
	9h+EVMrlysJ+a1GuJFJg1XrifE1mPCWt2om1NFQt4xW5M6Fg4aa4p7R0+kVOtFjJ
	J0uTxd7lIu26yaMf0wVZaibYXBvsvtXNaRy/XZ0Q75RJHDPgr53kMdOo6B0s8ScV
	RDCesZFYmUjuFIAvdpDCX0sB6mga3HEZw9gAYArymVyISTVBpTJj0jyZ2dAygG6/
	6HICRO/TsVsuUm6hku88lnjWT3x0vbNDM8ThaiUNsxzbyC8e+5rP+L5kniMUDC+q
	E++a9uM/tehTxBnoLIgfyiMgaEU6oLG2Scwpo6LARgBqy04zxhZxUnVGbyYMA+E8
	frZiftCb1MzCq62n3YQ+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797250220; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHZpcnRpby1jb21tZW50QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:YKez0xUpSanI3uivA4koog4Om64rbdITwZm2FK/VZlmmA7s
	e2AeK6nPSArdp1DDNpWVfObL7FwgyhvGnsgl/V3KoLX85T3LttjSYg/RND25HJqP
	JpyouN3puzPq9pJxOtwA+Fcl6FD024GBxsABgKZrQhVXb58YgrNsw6+3jQDUt/fT
	NDSYiufqmV0n7nF3PUQWLxNgYJpkZigtYO3B9T0bmTNH7z1SPgnwA47yjzTVy5A6
	xdU36nHWNQKf5sCdReRSXrf7dH61IicoiNvuK7t9xNIJ5z2Pep+U649L205kzGRw
	wkmMznNBqIz3TDIlebjE0WGbSmTeyQ8wu01GAMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=15;
	hn=autocrypt,cc,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:WJzyk1dlWkYwFftiHG2BvavN3l4V7KdqNpRScZQtH/8=:ReIqGsjY51mYWEP73AiGXSrb0iMl2Zxq1cFTzxGRjdY=;
X-ME-Sender: <xms:rNwfa3rIVDw7O4KkFoPmoyr9MBDR4Cla3w1L5NJSe5YpFKktSZqP8Q>
    <xme:rNwfa0v5I6lCeDtBCZJJFV9mTXNXSWukYfBh_DLro54nn-YetHt8KPH-bNSOxpK9m
    Id1zr9EC0ocP2SYgkngFXkxms7aWlTW_nLP7msvqa2CMkHIfda7>
X-ME-Received: <xmr:rNwfa-1ejI3zNtBO48-hQS6mvp5u8jOro4F2eOjOzoLUvaMEbHDRau9CAuEReq2MpES3Xfmz_NZdpPznU1vkPdChi44vJ6WwNA>
X-ME-Proxy-Cause: dmFkZTEflW0JQlWuCHBEIJ8U9JgOPrBcuZMtfqUR5X1RVKbuuQSvqoAOjgcZVrnitnVYh5
    viUNwFzcOFSgWiMhjKHt5n94C0cSkFuZtwzv8cOt1ZHuIYDFGyf3O9o8zpXhWsRCocjHO0
    OtvovRewBcTpsM1WfpVPHcDGx7hP3bdYOhyhZOHyuCRS9AJ1XmXJl9n5hxfjY884wrA5Rz
    8qafKpj0CEV8Tj8yHLcQCTfyuO+m/ljaGRTeXVD+c7ywgvY7vyQNT112iqHFC9sJOZRgmB
    JLxzMf+L7BP+Q+0WUIqOb1kWwLOQ+/W3MlVP4LnTKOx4pfS0iT+aCNzqmVvwl3qxyLlWTp
    YxIlmNwsuZeP4UjDsTQ0xamu79IDBKonk9UCPOC9U5mAIRF5Jq2MaTxVQHKbfLp8P5n0WG
    VJ/DdtNhYJBc9ReIvBJJ4F5cz3XI4DyGksWhcaUptUYa89On6OmAlz6fTtR6p19hQwYZ3x
    ar28P3B/IH+yd/MEyoTSzR00rIptx/zXyZra4pBo4aukte7Htph6D0JPBwHthEeZCfKLEp
    N86/siEUDC7HDkf81tXtvqm/d5fLEKzHTGXOFmG6QCH25shE15olqpEv4/x/GUnkRfBMEj
    pn052z8vNVohWtpSh1tOXkbfTBghd+5As/k//O42MUIqJJ8/TYTJVD3yG4oA
X-ME-Proxy: <xmx:rNwfa3HQi0NXdJN3fCQ_wAzgz1yNRSHcmUIjdnmSItIR6xrANAERng>
    <xmx:rNwfaxuvuRkxk1Qbdji_BVDekya2EHope2OushTIIZkYYBj0TBhPDw>
    <xmx:rNwfayrht2A3IKQEewNrjL5tN2Oc8hOen0xrLnb6Y8e7Zq33LX1fHA>
    <xmx:rNwfawVdyeq9xIpZhs4usF6LsrZw7E4zxjnef-VrMdKQDMB17UHMng>
    <xmx:rNwfay6CbxbFLQmMdEjmIb3hgJi5mYsTXCM0K8uYIb-YZCxMyBtfXIbH>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 07:10:18 -0500 (EST)
Message-ID: <24795351-4d20-4ad2-a08d-72ed50dd9657@invisiblethingslab.com>
Date: Mon, 14 Dec 2026 09:10:17 -0300
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6] Add VIRTIO_F_DMB (Device Memory Buffer)
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jasper Wise <jaspwise@amazon.co.uk>, virtio-comment@lists.linux.dev,
 Alexander Graf <graf@amazon.com>, Jason Wang <jasowangio@gmail.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Parav Pandit <parav@nvidia.com>, nh-open-source@amazon.com
References: <20261109143451.60558-1-jaspwise@amazon.co.uk>
 <52fe27d3-e926-4282-b145-e0dae8b42310@invisiblethingslab.com>
 <20261214063253-mutt-send-email-mst@kernel.org>
 <b656fb5f-cbe7-4c17-ba0c-37667dc085dd@invisiblethingslab.com>
 <20261214065305-mutt-send-email-mst@kernel.org>
Content-Language: en-US
From: Val Packett <val@invisiblethingslab.com>
Autocrypt: addr=val@invisiblethingslab.com; keydata=
 xm8EaFTEiRMFK4EEACIDAwQ+qzawvLuE95iu+QkRqp8P9z6XvFopWtYOaEnYf/nE8KWCnsCD
 jz82tdbKBpmVOdR6ViLD9tzHvaZ1NqZ9mbrszMXq09VfefoCfZp8jnA2yCT8Y4ykmv6902Ne
 NnlkVwrNKFZhbCBQYWNrZXR0IDx2YWxAaW52aXNpYmxldGhpbmdzbGFiLmNvbT7CswQTEwkA
 OxYhBAFMrro+oMGIFPc7Uc87uZxqzalRBQJoVMSJAhsDBQsJCAcCAiICBhUKCQgLAgQWAgMB
 Ah4HAheAAAoJEM87uZxqzalRlIIBf0cujzfSLhvib9iY8LBh8Tirgypm+hJHoY563xhP0YRS
 pmqZ6goIuSGpEKcW5mV3egF/TLLAOjsfroWae4giImTVOJvLOsUycxAP4O5b1Qiy+cCGsHKA
 nCRzrvqnPkyf4OeRznMEaFTEiRIFK4EEACIDAwSffe3tlMmmg3eKVp7SJ+CNZLN0M5qzHSCV
 dBBkIVvEJo+8SDg4jrx/832rxpvMCz2+x7+OHaeBHKafhOWUccYBLKqV/3nBftxCkbzXDbfY
 d02BY9H4wBIn0Y3GnwoIXRgDAQkJwpgEGBMJACAWIQQBTK66PqDBiBT3O1HPO7mcas2pUQUC
 aFTEiQIbDAAKCRDPO7mcas2pUaptAX9f7yUJLGU4C6XjMJvXd8Sz6cGTyxkngPtUyFiNqtad
 /GXBi3vHKYNfSrdqJ8wmZ8MBgOqWaaa1wE4/3qZU8d4RNR8mF7O40WYK/wdf1ycq1uGad8PN
 UDOwAqdfvuF3w8QMPw==
In-Reply-To: <20261214065305-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/14/26 8:53 AM, Michael S. Tsirkin wrote:
> On Mon, Dec 14, 2026 at 08:51:58AM -0300, Val Packett wrote:
>> On 12/14/26 8:33 AM, Michael S. Tsirkin wrote:
>>> On Mon, Dec 14, 2026 at 08:29:35AM -0300, Val Packett wrote:
>>>> Hi,
>>>>
>>>> On 11/9/26 11:34 AM, Jasper Wise wrote:
>>>>> From: Alexander Graf <graf@amazon.com>
>>>>>
>>>>> Virtio devices assume R/W access of guest RAM to perform DMA into it to
>>>>> access its virt queues and data to operate on. This basic assumption
>>>>> leads to multiple problems:
>>>>>
>>>>> Confidential Compute - In SEV-SNP or TDX, the host has no direct access
>>>>>                           to all of guest RAM. We work around DMA access by
>>>>>                           having the guest limit DMA access to a common
>>>>>                           shared memory window between guest and host
>>>>>                           (swiotlb).
>>>>>
>>>>> Vhost-user - vhost-user backends require access to all guest memory, not
>>>>>                 only the memory they are actually supposed to access. This
>>>>>                 is fine for trusted backends, but if you want to limit
>>>>>                 visibility into guest, you need to do weird stunts like
>>>>>                 bouncing memory in the vmm [1].
>>>>   From the Qubes OS side, we've been working on virtio-gpu on Xen (with a
>>>> vhost-user backend + a frontend implementing virtio-mmio on Xen PVH), and it
>>>> turns out we also have a need for a fixed region… but *not* for restriction,
>>>> rather a pool/arena region for performance.
>>>>
>>>> Our use of Xen grants already restricts host visibility into guest RAM to
>>>> only the regions the guest specifically wants to share —dynamically— and the
>>>> Linux kernel already has DMA hooks for virtio devices that grant the memory
>>>> used for virtqueues, payloads and so on to the backend ("host") domain.
>>>>
>>>> However, we ended up hitting a performance wall using that model as-is: the
>>>> gpu backend was constantly mapping-unmapping the payloads (command buffers
>>>> and such) through very slow hypercalls. And to fix that, I've implemented a
>>>> custom pre-allocated arena region, which is… weaker but vaguely *related* to
>>>> this proposal overall I think?
>>>>
>>>> (In our case the pool is owned by the guest driver, which writes pool
>>>> base/len to MMIO config region on probe. The backend uses that to eagerly
>>>> map that ahead-of-time and share with the frontend, which reuses the mapping
>>>> whenever a payload address falls into the mapped region.)
>>>>
>>>>> To restrict DMA visibility, virtio-iommu allows the guest to open specific
>>>>> windows into guest memory to the device, but it comes with its own bag
>>>>> of problems, such as dynamic allocations and complicated device <->
>>>>> iommu connections that need to be represented reliably.
>>>>>
>>>>> Instead, introduce a simple mechanism that lets a device communicate
>>>>> through its own dedicated shared memory region: Device Memory Buffer.
>>>>> A device that offers Device Memory Buffer exposes a shared memory
>>>>> region, owned by the device, in which the driver places the virtqueues
>>>>> and the buffers they reference.
>>>>>
>>>>> Once VIRTIO_F_DMB is negotiated, an imaginary per-device IOMMU
>>>>> translates bus address N to position N in the region, for every N from
>>>>> 16 up to the region's length, and translates no other address. That
>>>>> covers the virtqueues, the buffers, and memory a request refers to, such
>>>>> as the backing pages a GPU driver attaches to a resource. To process
>>>>> virtqueues the device reads and writes no guest memory outside the
>>>>> region. Addresses that are protocol messages about guest memory, such as
>>>>> balloon page frame numbers, keep the meaning their device type gives
>>>>> them.
>>>> ..but we don't want it to affect the backing pages of guest blobs
>>>> (virtio_gpu_mem_entry), those deliberately come from arbitrary guest
>>>> userspace applications (I have in fact proposed spec changes to upstream
>>>> what we're doing there[1]).
>>>>
>>>> We only want a fixed memory pool to avoid dynamic share-unshare map-unmap
>>>> churn right now. It would be nice if we could somehow fit our use case into
>>>> this proposal if it gets accepted and implemented, to not have more than one
>>>> fixed-pool-shaped thing in the API surface! but this difference is making
>>>> that seem a bit difficult.
>>>>
>>>> If you have any ideas on how that might fit into your design, please tell
>>>> me!
>>>>
>>>>
>>>> [1]: https://lore.kernel.org/virtio-comment/20261124211931.809982-1-val@invisiblethingslab.com/
>>> So what is wrong with just mapping this pool in a viommu?
>> Xen grant-dma-ops is already our "iommu"; mapping the pool is not an issue.
>>
>> I'm talking more about the entire concept of having a fixed pool/region
>> that's negotiated between both sides, and having the kernel allocate
>> virtqueue payloads from it.
>>
>> So far, Linux has been using straight kvmalloc/kmem_cache_zalloc/etc. for
>> all of it — I have custom local patches that do gen_alloc from the pool, and
>> custom MMIO config regs to negotiate the pool.
>>
>> DMB sounds similar because it also negotiates a fixed region (but provided
>> by the device as SHM, not by the guest), and so it would also involve having
>> the guest suballocate from said region?..
>>
>> The mail above says "virtio-iommu allows the guest to open specific windows
>> into guest memory to the device, but it comes with its own bag of problems,
>> such as dynamic allocations". Well, we also have specific windows into guest
>> memory working just fine, and the dynamic allocations turned out to be a
>> problem indeed — a performance one..
> So ... don't do dynamic allocations? What is forcing you to do them?

I've just said that Linux has been dynamically allocating from anywhere 
since forever, and I have patches to make it not do that, but that 
inherently involves negotiating a fixed region with the device backend. 
No one is forcing anything, I'm literally replying to a proposal that 
involves standardizing such a fixed region because I would like to 
reduce non-standard modifications and standardize/upstream what's possible.

You have not offered any ideas on how that could somehow be done without 
modifying the spec, only short dismissive "just do X" replies without 
understanding the issue.


~val


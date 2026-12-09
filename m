Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827548;
	b=I4BaFS0wDxdvuk1gMWAgDviWs2t+egFVN6WMuJcNRZARNabvC2S9Imv7bCtiBRh4/mlS
	 U4MSbBbjOxbqhlPvDOwj4A/O0tZ+M0WFjr4VPik3HxNO57C6sxsiKq0OPQT9EprAGiiZz
	 5wsl6jFDPf34vEqBG4JNHItTeA25jhOSwoYboEWEA0CGrGm3qA7g4A5b8WSGk0tbx9+IN
	 jnjpDg9hi5H3fVMkKg+MsKRF3ua+Zvoe4PpBWcvlfiLVakhjiMPg1hj3r8GhNeUwGB3bG
	 5JTDRqN0RuuyC7LIzdB1B9OXKCyuFTIJQfkyUbY4Tbuj/Ozu1c8iC7+o0zrysEpBMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827548;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=YcUEXwIxw4OAMv18wBI+WBn55U5sCRsg0zhim9WwClo=;
	b=sczfdtrQRj/olruQ6ruvzhvGc6Jwjk+TbZnS9T6BOoVx6dbdUCj7SJ2Mliue8P7G61a4
	 aDg2h8WGcU29YWW6Tl9OSXHE9ZKEOiGZT+oMecydVDQA9BgJLewHb4N3LKmKYU+qegR1z
	 rFIgD83OhgVXcEzCH/geYEp1GQlUagS0D1EGNFkja3VGyoZM5jfmuZUfIjrgzHZEuRG7v
	 2s8zSYh+qAwkYe+xvxmCcBvqBP86vqjQ0M/lyJyt25e+ffYfHNL2D6Y6KhEwwcTjPWPrD
	 ZiU/TVNTVOHUuelHSQnf5ikIFj/f9UoMPT9t6oZwUvkK7EN819qV/xDOD/2iuochuzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FoazltRB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B02606A31D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 14:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FoazltRB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796827546;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YcUEXwIxw4OAMv18wBI+WBn55U5sCRsg0zhim9WwClo=;
	b=FoazltRBWTMD8C9o4+qOnm5C8L5ddOFn4xchVLalkA7STqsUfH2+lz1yp4Mhkx9ExLz9hk
	5x1sgfq31kvZoQgqFuXQ6CHMj4d3r2mTCDkEXka8agEp99NXgXaLPnyEL66pE8KKWUtUb2
	K3oiKNQYua08j4M9v+CVI9ExyPTrQ1M=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-104-tWSkpjMpMPGYqg5M-sBxSg-1; Wed, 9 Dec 2026 14:45:42 +0000
X-MC-Unique: tWSkpjMpMPGYqg5M-sBxSg-1
X-Mimecast-MFC-AGG-ID: tWSkpjMpMPGYqg5M-sBxSg_1796827541
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso498550f8f.1
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 06:45:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827541; x=1797432341;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcUEXwIxw4OAMv18wBI+WBn55U5sCRsg0zhim9WwClo=;
        b=WTuX5cnkziXmmwqRLT17wNuBupHa+sDa2xq1Hg9eQFkloBe9MEZXSFK4SYOyMNBu5X
         c7vgJ10PxVSMHEz7GIdV/sSbSShXtxGR388YNRuZGGeVAham66LT6qGid0ZTV5jIkGXh
         2J35Riwt/OraOYwl0JVJB4lUhBP027nOMUyWPQk+1cq6SyWwGp2UB0ykyAI0aUHf4raT
         Nl7xhOYtxKAzwBI5Siu18hhTWweA7foDNf7NSLo+X/uuRaiE0DLKNJFRf5kQbcsZYurm
         XQm+jp9KX8I8RFPjng+BKFCQGzIoEXzMNkKehSTvP7CHFnsEpN9Kk9KwBDDLHZuSBZzd
         tIEA==
X-Gm-Message-State: AB4q+uEDOICpQ8UExRTDGorSgpGDka7S+qrEWULvWPDl3fnGbSHtEGJ6
	lUBefwbfzCk5sO2jHHP93TQ+4ZjYLbRjMr/REMbmmx0WcnNpsGGsAie81OMnT7PbfjV/Kn3gOdV
	wn6LuTXp0DXSZMpHxdNYeLDOrV1eK1cjVdk6slN/CxmIiCDdHRhOaoJHOLVzGmhR7s6vJ
X-Gm-Gg: AZFdTZeM9GUe7XLu2dkSHVdfpfNgI/6ijjDR1pfRjZ+HjWOpTdVofcajUXgZc1GUaGN
	L3p8Zemb0GWOkpJhryJb2LT1uica6TsRNCibXWVa3+QFGpdzjhxhT3qyO2xKH79OTKXlNNigdRJ
	/kyV6SwYwas/KBK2WLgcAwDWSRnbihHeSATKeEJUrC2STiraDIKVt8teBQA11gLtx4M5Zx2FM9p
	kvYWXJqS8k02Ygx94jgn6JTVqnZHyAEy4kRSMTguY+fMcJDIfca6Y2bvzapfRlOoJJ/YCdJsBF6
	4qbL5OlFJd7bit4fobxpmdOryen6d/+SrkDy7MrOe0XL5TxneHUFd4eqH7ud1aMZYpieOOderlF
	9Xxy29h22kZwrTnvcVRwB/3MNQSDIwShqRj5mrdej
X-Received: by 2002:adf:e008:0:10b0:4a7:e4c7:2795 with SMTP id ffacd0b85a97d-4e04a07fa39mr3894524f8f.36.1796827540912;
        Wed, 09 Dec 2026 06:45:40 -0800 (PST)
X-Received: by 2002:adf:e008:0:10b0:4a7:e4c7:2795 with SMTP id ffacd0b85a97d-4e04a07fa39mr3894492f8f.36.1796827540334;
        Wed, 09 Dec 2026 06:45:40 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm6933444f8f.10.2026.12.09.06.45.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:45:39 -0800 (PST)
Date: Wed, 9 Dec 2026 09:45:36 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: virtio-comment@lists.linux.dev, Cornelia Huck <cohuck@redhat.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
	Parav Pandit <parav@nvidia.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Matti Moell <matti.moell@oss.qualcomm.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <20261209094445-mutt-send-email-mst@kernel.org>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BrtzBLixPR2Hc97SV1GhcQo-hUgP5nrxJc8__Fpmb8g_1796827541
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> This series reserves device ID 52 for vendor-specific devices and adds a
> minimal device specification for them, as suggested in the discussion
> of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> patch [1].
> 
> The Linux DCP display driver series [5], to be updated, is planned as
> the first user. That driver is intended to be upstreamed.
> 
> As the device ID alone does not identify the interface of a
> vendor-specific device, a driver is not selected based on the device ID
> alone. Instead, a normative statement requires that the driver identify
> the device by platform-specific means before setting the FEATURES_OK
> status bit.


There was a suggestion to use 0, can you pls include a short discussion
of why is 52 preferred?

> Requiring the identification only before FEATURES_OK allows for generic
> code, such as the Linux virtio core, which currently resets the device
> and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> [4], the normative statement addresses the driver rather than the
> platform, as the platform is not a conformance target.

So why not DRIVER? Seems more logical.

> This series does not define an in-band identification of
> vendor-specific devices. Such an identification, e.g. a UUID in the
> device configuration space, could be added later through a feature bit.
> 
> [1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
> [2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
> [3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
> [4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
> [5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
> 
> Peter Hilber (2):
>   content: Reserve ID 52 for vendor-specific devices
>   virtio-vendor: Add device specification
> 
>  conformance.tex                            | 12 ++++++++----
>  content.tex                                |  3 +++
>  device-types/vendor/description.tex        | 21 +++++++++++++++++++++
>  device-types/vendor/device-conformance.tex |  4 ++++
>  device-types/vendor/driver-conformance.tex |  7 +++++++
>  5 files changed, 43 insertions(+), 4 deletions(-)
>  create mode 100644 device-types/vendor/description.tex
>  create mode 100644 device-types/vendor/device-conformance.tex
>  create mode 100644 device-types/vendor/driver-conformance.tex
> 
> -- 
> 2.53.0
> 

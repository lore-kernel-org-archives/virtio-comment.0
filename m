Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155309;
	b=Q1povTTXDcNRx6czIYroA1cpGXQv/Mpj2hkr5lCxdm85mGlucU73Wuv+T7ElRxUkxE0U
	 K7i1K/+5NUQrgbeNTVwDa1vKvE2rBMZSze97Tq300+/SIzXJDJchFknrTRMDc/FiHsQJM
	 FXIH/TLrwkA3dhirIT4v7RV5cTN/UbkZYL18MVskXT5h+F0J+oA8G172XTrZhh7X7GgqJ
	 34ybxCYapHVhuU7QNF7OdwVK3xZ+tYSoiQ9tedvi4AgB5IfKnI/a1RMGs9X1aFp1t2uuO
	 LjEhZaohnXKA3kAlfDYRtVjsdixTDBzfw1UFsiXbwBySLqHoVdFNIAaAYKSyeG3SIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155309;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=ILhOJxQ2+cZrHVdls+d8l0AGTZW9OIQsSqYwx8l8018=;
	b=Yh+VWgc5WnkEcz7rllReVhqBggj7t8v45RpdR+jpBpphG4TgTjd95rekJJ3jOr2hrrr4
	 XpVgsVzLB6H+8qbpt6D0JcG1mUbzPulVskISY2kzzQKMX3NAtbavQyoa1lmcrl92GgYK9
	 yDyavrCJuAxubyeM2Ipmz+eyK6zAi2xm9c5qe9Q7C4VWJxVQl9V1Y/38c5Kbyyt6dQtRa
	 t3P+5LY2g+fVeE52SCNVwz06yKxXbWioBLWkxIEhv89uDErp0m11M2LeCLTN0K279Qn+i
	 bxp9dGtjwLX0UI7OO5k9tHiznIA1fKBUsKTgdbWpsLyHqIlnRrzCJm0KbXSXpQ/EShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="YC/7h/Z8";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D81E606A327
	for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 09:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D81E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YC/7h/Z8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797155307;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ILhOJxQ2+cZrHVdls+d8l0AGTZW9OIQsSqYwx8l8018=;
	b=YC/7h/Z8cWNLaw+Hthjpquh64xLBpN1WfV6wHTT7QMkPmcpRpGO/NOP4tR9uUMeLK1Xrv0
	f8H8QMiRKrj+kiRYWprYr+DhktYDpM+/STTSq3JwsJMNMYZY/5PAd303+eK2lTGKwa1VMN
	GDNNAPPY3pj2P/9Kx3M7eum3kv3zzNY=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-gZ3K1M3qOs6OMsgaFVa7oQ-1; Sun, 13 Dec 2026 09:48:25 +0000
X-MC-Unique: gZ3K1M3qOs6OMsgaFVa7oQ-1
X-Mimecast-MFC-AGG-ID: gZ3K1M3qOs6OMsgaFVa7oQ_1797155304
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a82fb7e71eso1316430f8f.0
        for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 01:48:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155304; x=1797760104;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILhOJxQ2+cZrHVdls+d8l0AGTZW9OIQsSqYwx8l8018=;
        b=RKK2kCEnFX7/a8MabgSy9WN9Fkge4lXh+0n4IHVUg0YAnWKDrQHCqg0GiICLGAI1E8
         En/+GeLxETrFHzG9MIPwBNkM7xZQ124ezQ3LvigtfkyYjh6l0chUR6d6lTge1tD1vBig
         00ebZ2GhmhV4Fx3zlpTELFgskU0E1+xbDVlr7o04bXAYjIDD5/AYO2W3OTFLjiqQizYT
         yrNrzn49vaWB6aslO7zapj71cSaLBmLVTEgJcoULyCtGMAy/Dd//toVYtYl+sgti+/Yt
         iIke4QA0900jnV1LqLLBYJG7JhZxpV6UBI85QkFBgbSERWlGoRpDILfu8Ch9lNfvYSK8
         m+Jw==
X-Gm-Message-State: AB4q+uF/Wv5ECMoOHHsjAQmrg47HqSBcm209w7iPyq1CyWXJvI3CPoEk
	l8KmjprPY43ckn88MB4CObCD4k3BLbUYgoAGHsOHIXWFGz0f2+Y/Jw/pyK1B/W/fed/1V0lJqZX
	GvUaQQcCOen2UIIavXOzJW2cuhxvRXVgcY22jUFt2EV1CSk4lDoPUKKOuUuKFwH4xX6ND
X-Gm-Gg: AZFdTZdFaxz5W/pphH856z+ul6gqvlviXAB4+xBNv8zO5ctBIlwkyiqbZCiNtLiOSLf
	4kOQ46QB3EDSylfKzIrVXH6hBKTEWjwZomJrJQL1DHzPoN3uYAoxhLgEfXGVpRCNf6ElsUmyWTh
	hYLlXFdpqy4mmBTW7k5BGtYdhHUuyKu2P2Zoyp+84df7kYxy2bWBwwZC45vXAhnRUeRwDFqRypm
	uIg0eo/c+0W1+Bq19BFczlJwG3pyQh6Lwvv62VwzmJ5qgY5qz+68PxcdTaZWTzgYFlxRoHgERsj
	zQuyES9M2u1gmNWTIFru4iBFgyEQkfMQM7SE+j3h3YK8nd/KEyeJtnPm3htUUWN6jUFIgnWSXpd
	0TuMcSLqu2g7yv6F/UH+wwPm25RLvrZe5qvSy3l1ujw==
X-Received: by 2002:a5d:5d04:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4e4e65cdce3mr6085971f8f.51.1797155304322;
        Sun, 13 Dec 2026 01:48:24 -0800 (PST)
X-Received: by 2002:a5d:5d04:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4e4e65cdce3mr6085951f8f.51.1797155303726;
        Sun, 13 Dec 2026 01:48:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm2899708f8f.39.2026.12.13.01.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:48:22 -0800 (PST)
Date: Sun, 13 Dec 2026 04:48:20 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Joe Hattori <hattorij@google.com>
Cc: virtio-comment@lists.linux.dev, parav@nvidia.com, keiichiw@google.com
Subject: Re: [PATCH v2] virtqueue: require a driver memory barrier before
 reading used buffers
Message-ID: <20261213044611-mutt-send-email-mst@kernel.org>
References: <20261211074338.395732-1-hattorij@google.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261211074338.395732-1-hattorij@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Gv4jimi8b9_b1eODUXIGH6P6SE7efXjsx-p2jiRFPa4_1797155304
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 07:43:38AM +0000, Joe Hattori wrote:
> The spec requires driver memory barriers when making buffers available,
> but not when receiving used buffers. Without a barrier after reading the
> used idx (split) or the flags of a used descriptor (packed), the driver
> can read a stale used entry or stale buffer contents.
> 
> Add this requirement for both ring layouts, and add the missing rmb() to
> the split example, matching read_memory_barrier() in the packed example.
> 
> Signed-off-by: Joe Hattori <hattorij@google.com>

Acked-by: Michael S. Tsirkin <mst@redhat.com>

Pls open an issue and request a vote.

> ---
> v1 -> v2:
> - Clarify in packed-ring.tex that the device updated flags, per Parav.
> 
>  conformance.tex | 1 +
>  packed-ring.tex | 6 ++++++
>  split-ring.tex  | 6 ++++++
>  3 files changed, 13 insertions(+)
> 
> diff --git a/conformance.tex b/conformance.tex
> index 9af31e2..d10d093 100644
> --- a/conformance.tex
> +++ b/conformance.tex
> @@ -101,6 +101,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / The Virtqueue Descriptor Table / Indirect Descriptors}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / Supplying Buffers to The Device / Updating flags}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / Supplying Buffers to The Device / Sending Available Buffer Notifications}
> +\item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / Receiving Used Buffers From The Device}
>  \item \ref{drivernormative:General Initialization And Device Operation / Device Initialization}
>  \item \ref{drivernormative:General Initialization And Device Operation / Device Cleanup}
>  \item \ref{drivernormative:Reserved Feature Bits}
> diff --git a/packed-ring.tex b/packed-ring.tex
> index 3ee55a1..0579724 100644
> --- a/packed-ring.tex
> +++ b/packed-ring.tex
> @@ -729,3 +729,9 @@ \subsection{Receiving Used Buffers From The Device}\label{sec:Basic Facilities o
>          process_buffer(d);
>  }
>  \end{lstlisting}
> +
> +\drivernormative{\subsubsection}{Receiving Used Buffers From The Device}{Basic Facilities of a Virtio Device / Packed Virtqueues / Receiving Used Buffers From The Device}
> +The driver MUST perform a suitable memory barrier after reading
> +\field{flags} of a used descriptor and before reading its \field{id}
> +or \field{len} or the buffers it refers to, to ensure it sees the
> +data the device wrote before the device wrote \field{flags}.
> diff --git a/split-ring.tex b/split-ring.tex
> index de94038..27a1c9b 100644
> --- a/split-ring.tex
> +++ b/split-ring.tex
> @@ -473,6 +473,11 @@ \subsubsection{Legacy Interface: The Virtqueue Used
>  The driver MUST NOT make assumptions about data in device-writable buffers
>  beyond the first \field{len} bytes, and SHOULD ignore this data.
>  
> +The driver MUST perform a suitable memory barrier after reading the used
> +\field{idx} and before reading the used ring entries or the buffers they
> +refer to, to ensure it sees the data the device wrote before updating
> +the used \field{idx}.
> +
>  \subsection{In-order use of descriptors}
>  \label{sec:Basic Facilities of a Virtio Device / Virtqueues / In-order use of descriptors}
>  
> @@ -728,6 +733,7 @@ \subsection{Receiving Used Buffers From The Device}\label{sec:Basic Facilities o
>                  virtq_disable_used_buffer_notifications(vq);
>          }
>  
> +        rmb();
>          struct virtq_used_elem *e = virtq.used->ring[vq->last_seen_used%vsz];
>          process_buffer(e);
>          vq->last_seen_used++;


interestingly, if we did:
int idx = le16_to_cpu(virtq->used.idx)

then here

virtq.used->ring[idx]


would only need a barrier on alpha.


anyone, we don't need to optimize this.

> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

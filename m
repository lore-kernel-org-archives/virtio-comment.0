Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975023;
	b=Xd6XkMe9DSvdBuA/YsT9g7HAcT/RDe86JivaSvkk2K0oWYFhHcKLzl2MEhzzxXLWJan9
	 lT4jpSKWyMtrQ1uKIf8CnaGEbIoTEFjRipUdpXa7B96SbSjgOBQFBJcvSghsxKjQOl0E2
	 3hoN0xs+vCEiaGKNzow0AYTo4s0kzNUfkZb6EGFq3T2ivyAOW/jm78fg/ORBK9V/az7HZ
	 nyyOfo+7wdWemLyEI/+f1SrEiMOdtDWq0+2JzegGNJ1Ml9IuQjfTNInuduPPwk/bYldBD
	 5V98BG1V5G2xyVWWL4KpyQyXV5m+dPaQbAtpMUrGD5iLAhKhJHzhjd92Eq/cTtJ0VUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=CcM71FbMScEocMyTTn6R051/FiQkldoRNPhq88CQi/U=;
	b=ywtMV27ncd+VbyRWnJDTJAGsCIXNC9xadoM8+sEYVU//e2Q7OvAhG8ytfF8rkaRBphr7
	 LQI8PhxR0WnVezHFvbhWFUE3W0rNjT8HR6agGC1+dI/LQ18oa0inCcNLlDwpwE0RcYh1x
	 PwbrwHB3YWSQdikmxGP3gPdEuJj9iQK8qnBMLMOFLRV+YgKh0p+pPlLQDePYWBw0EYxob
	 JQ2lrvviabxmM1DC8i/VXDh3se54Wrf+u7LFabk9/i2dojW3NTG585uKHntSjRCIwGJtt
	 iPcS8HNA/4H5er5nCU6uBr+ZDN893u7KyjUtgiOQWa2dg+sel/ni7lHUmJ4DwisFzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hattorij.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FT96pdA4;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FFC606A31D
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 07:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hattorij.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FT96pdA4
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso599299a91.1
        for <virtio-comment@lists.linux.dev>; Thu, 10 Dec 2026 23:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975022; x=1797579822; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CcM71FbMScEocMyTTn6R051/FiQkldoRNPhq88CQi/U=;
        b=FT96pdA4ruiyqEJ9iur565DjMIN5bf2Nlh+qdREJ6Vs7NbJI2avf9rzlIdqdBIiZit
         OFZf1gktwaNEKIU9cAjZlWKQEwRxLms6xVw389jITsAiy/51GV19Q5J5zmKNWpn0sMLW
         SgesHOTeO6o62JVpKkY7UO7NjLn8abs9M3kqMI5HCO7QTEz4JbtJ3W2jGq7TQduwZh9/
         ae4UHY4qIpkzG65cpbjjLXyzcruyQO98vXYcV0rGFuAmbxhPLkWScs70EofmbpPUUiPN
         n7HpOUcTNoEVv8h+wCEdoiCdjKWQhGGTX0as6kpsiAMentv5Og1bdtyuoBWSQgRLxmwW
         vC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975022; x=1797579822;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CcM71FbMScEocMyTTn6R051/FiQkldoRNPhq88CQi/U=;
        b=Qqt4i4Un5T8877fvYQ2bKE07B/XKE4Ta2TkIgIXDIPMwwvcdv2k82XTP1lEozNXsqD
         KzhQu0vuN9/786CMmB6uvP/zecYVdd9/EArVlXH1E3TM+NAG2FxfEn3e/wTJpT4xyO+4
         OXNtlb3nqqTL3gVKwWSU4TRsNI+69ASJIQn3zcxy4HQ9KaxXj8z6NpNT+/xK/Bpe/B2v
         TubfB8rMgUuoKkgjsYQ628a9O0W2MzwmXrp3FZlDNRcv8IaRQRI5QohYBSwuUXd8UlmY
         G+tqPMLO0qBHtdYD/2i98wxojC/nhtD4vZ5TU1RdHomqUKmHGGDyUpnK5vy5K1JHN5zm
         wKlw==
X-Gm-Message-State: AB4q+uG7poz9V5c4C4Hh21gEh+tti+J0N+rqpw7q2+HvqbPeDQgH+Vjt
	DbV9pXVfgUSfCUjMDP9mrp9Og6gUdkSp8PCv1GJx6HkMVnb6x9FcWprjbaxaWfTnzes52iAFrDC
	rWFwCarud3bVinqSZvtBHm/+XsUNQmwgRXuEkTJnUgn2vPvv9SH5+0gUVH/yHR/yxThCiqrbAjh
	Iaa0i983WU/FYsoyPnEqy02GUMddA4Ga6WVrISEbViwt8pITwjSnayIFq0UQ==
X-Received: from pjbot8.prod.google.com ([2002:a17:90b:3b48:b0:3b4:f94e:f40b])
 (user=hattorij job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3143:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b8ba41fcbemr1660525a91.1.1796975022051;
 Thu, 10 Dec 2026 23:43:42 -0800 (PST)
Date: Fri, 11 Dec 2026 07:43:38 +0000
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211074338.395732-1-hattorij@google.com>
Subject: [PATCH v2] virtqueue: require a driver memory barrier before reading
 used buffers
From: Joe Hattori <hattorij@google.com>
To: virtio-comment@lists.linux.dev
Cc: parav@nvidia.com, keiichiw@google.com, hattorij@google.com
Content-Type: text/plain; charset="UTF-8"

The spec requires driver memory barriers when making buffers available,
but not when receiving used buffers. Without a barrier after reading the
used idx (split) or the flags of a used descriptor (packed), the driver
can read a stale used entry or stale buffer contents.

Add this requirement for both ring layouts, and add the missing rmb() to
the split example, matching read_memory_barrier() in the packed example.

Signed-off-by: Joe Hattori <hattorij@google.com>
---
v1 -> v2:
- Clarify in packed-ring.tex that the device updated flags, per Parav.

 conformance.tex | 1 +
 packed-ring.tex | 6 ++++++
 split-ring.tex  | 6 ++++++
 3 files changed, 13 insertions(+)

diff --git a/conformance.tex b/conformance.tex
index 9af31e2..d10d093 100644
--- a/conformance.tex
+++ b/conformance.tex
@@ -101,6 +101,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / The Virtqueue Descriptor Table / Indirect Descriptors}
 \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / Supplying Buffers to The Device / Updating flags}
 \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / Supplying Buffers to The Device / Sending Available Buffer Notifications}
+\item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed Virtqueues / Receiving Used Buffers From The Device}
 \item \ref{drivernormative:General Initialization And Device Operation / Device Initialization}
 \item \ref{drivernormative:General Initialization And Device Operation / Device Cleanup}
 \item \ref{drivernormative:Reserved Feature Bits}
diff --git a/packed-ring.tex b/packed-ring.tex
index 3ee55a1..0579724 100644
--- a/packed-ring.tex
+++ b/packed-ring.tex
@@ -729,3 +729,9 @@ \subsection{Receiving Used Buffers From The Device}\label{sec:Basic Facilities o
         process_buffer(d);
 }
 \end{lstlisting}
+
+\drivernormative{\subsubsection}{Receiving Used Buffers From The Device}{Basic Facilities of a Virtio Device / Packed Virtqueues / Receiving Used Buffers From The Device}
+The driver MUST perform a suitable memory barrier after reading
+\field{flags} of a used descriptor and before reading its \field{id}
+or \field{len} or the buffers it refers to, to ensure it sees the
+data the device wrote before the device wrote \field{flags}.
diff --git a/split-ring.tex b/split-ring.tex
index de94038..27a1c9b 100644
--- a/split-ring.tex
+++ b/split-ring.tex
@@ -473,6 +473,11 @@ \subsubsection{Legacy Interface: The Virtqueue Used
 The driver MUST NOT make assumptions about data in device-writable buffers
 beyond the first \field{len} bytes, and SHOULD ignore this data.
 
+The driver MUST perform a suitable memory barrier after reading the used
+\field{idx} and before reading the used ring entries or the buffers they
+refer to, to ensure it sees the data the device wrote before updating
+the used \field{idx}.
+
 \subsection{In-order use of descriptors}
 \label{sec:Basic Facilities of a Virtio Device / Virtqueues / In-order use of descriptors}
 
@@ -728,6 +733,7 @@ \subsection{Receiving Used Buffers From The Device}\label{sec:Basic Facilities o
                 virtq_disable_used_buffer_notifications(vq);
         }
 
+        rmb();
         struct virtq_used_elem *e = virtq.used->ring[vq->last_seen_used%vsz];
         process_buffer(e);
         vq->last_seen_used++;
-- 
2.56.1.987.g2ec0ab4260-goog


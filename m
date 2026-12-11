Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968301;
	b=19o05HWkTRkWyrBOOMuYOBQ5fxZy7ADLB3hD1PA1MIjmJ6/d+TzOzjQXxexydC+WC7/a
	 fhvwE/EK4/RXvn6e5ClvdhJBmaJasokPxANCu2yAOwJohWwRI6fNrTP3jyFGhzqmJAtmi
	 0KqoB8WxEo1+S1Nc7kdoHc/OlXeLdF5odl7XMto2B68ue0JwMDA99AlEbHUA5qacILI6Y
	 JitnSxcDV1Opi7+6aU+m25HsGgty2t3lGJak4G2N2JyXcfmW3ZGriRelKp3iZ2Ka/H1fK
	 y0Oh3zCxrgcmXhBXqBB3Tl6XGuYdcoTiH0fWWKua91zmBYYyfzv64lnB8Vl7Qk6CVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=uN+n7Htf6UZYnCXS9esOWYhPk+9t9THCcDZ3qB7t7t4=;
	b=gnoCqFNJlo7qvbUtIKe7pNiq0OhTfw7zN6qzOwkMTwQfbJReTeHbB3K0EqqiMSqWYYpU
	 aoOqJh6UnNKI+1V3urrstU01BvyM6UY2630FDpOIr2vun1xRgCwp0TMy9iMtRx3CiknNj
	 4Y6bUizlFt7K7y55r3pAP8ibCIu5AGWqWTeEwI516Yl8sqjfGAJem8ev3vxSno+iabhaV
	 /bPL3q5jr9lbmm8Wu8OAt0zrjWeznn6HD9lgtWFLpnbTL9Vb/+ysF1jNBDtEIWhII4zLt
	 l3zHOZrpl6LCxbnyJeasP7QhnVD8guAawW8gfd/i15E+gp3n66JKM2AFUYL+jOh+O7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hattorij.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=epEhGunU;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FC606A31A
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 05:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hattorij.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=epEhGunU
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so8351925ad.3
        for <virtio-comment@lists.linux.dev>; Thu, 10 Dec 2026 21:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796968300; x=1797573100; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uN+n7Htf6UZYnCXS9esOWYhPk+9t9THCcDZ3qB7t7t4=;
        b=epEhGunUyPidacD+Hie4QQONnLwmitoBBtaTeHMg1jVwyZ8LVVg8rhMdu5poIvKvKC
         quQ0NwlTjSGXcsUbKu5gBmVzMcz5yKleaKR2ZgVK4YL+TKb2Jwg4WE3V/iRRQZw2otPS
         /UOxrFFnFyGl3BUGrCSNnr3dM199z+zw4IcCqbhG1kNJuibBPS+v0LIRjsdeIHoQHURk
         oEnYJr9cwAwe/GaTbCcJ87ijJtdHYfKa5CZs8lFq3H2/DUPV+H1khiF45z9VPk0OdXn6
         ZRkk6qk3f1pDC1avxGYIEoIFjrHzbtWXIF1IXzLI6WFupehOqdeFjHRjy332Wj+0fcfJ
         KNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968300; x=1797573100;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uN+n7Htf6UZYnCXS9esOWYhPk+9t9THCcDZ3qB7t7t4=;
        b=h9QE0yOMm1u1rFh6RONqCIAbzrfI9bBThAqEuRlC4e1F4JmbeSjRHYbQTatIen9won
         nYdjUL+u6LuFfMzkiVUnyl8y6ZrTG2cy+xoe73Qr0zWn3mo/YIhtntKg9Z1PnOcqiH56
         wTNOFukvdbhrtgfXSsWzU93qnWju1FCV7+8UspwjxduT01a6w7ow5Wt6fBrqoeUSC2kC
         dKUVcy2/UZ9eoe3A3B1ExmAjgNSUUJe0FX4xKaiIcRQVbs/j9e3QFrxdWW0e6CelAZSj
         xZnMWeSjMOTsDI2kUWA3ZflPR4a78XXu1UHGx2C+nOEH6aYT0PEbMx8T13bmA10Tepuy
         wLDQ==
X-Gm-Message-State: AB4q+uGmFLWdwlwUN6EoxZtKgQR7EUZQdpgcXZyNVe9YcAuoD67dUgFU
	7PBVau9ugS4gSObSNDrFf0AjIzNVtkmE9abklYMWk96Qv11wa1JQz9F+TdRFU1W1bT8CcJBp1pJ
	99eVmoWDdKDKoM+UqL7f+q4vQjKBhBP16sGjqQNLPQ5m54FGMQtJjTkTnZ43xA2IczBYsWklvJp
	FUuIU8pZDgpbSA3cLs8PBx9nIvxLj0mq5O9HUJai9b5vrCnHALQe0HfcyZnw==
X-Received: from plkb6.prod.google.com ([2002:a17:903:fa6:b0:2e9:7bc5:bec5])
 (user=hattorij job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ef48:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f47b8f10bfmr16089795ad.16.1796968299730;
 Thu, 10 Dec 2026 21:51:39 -0800 (PST)
Date: Fri, 11 Dec 2026 05:50:04 +0000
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
Message-ID: <20261211055004.115165-1-hattorij@google.com>
Subject: [PATCH] virtqueue: require a driver memory barrier before reading
 used buffers
From: Joe Hattori <hattorij@google.com>
To: virtio-comment@lists.linux.dev
Cc: keiichiw@google.com, hattorij@google.com
Content-Type: text/plain; charset="UTF-8"

The spec requires driver memory barriers when making buffers available,
but not when receiving used buffers. Without a barrier after reading the
used idx (split) or the flags of a used descriptor (packed), the driver
can read a stale used entry or stale buffer contents.

Add this requirement for both ring layouts, and add the missing rmb() to
the split example, matching read_memory_barrier() in the packed example.

Signed-off-by: Joe Hattori <hattorij@google.com>
---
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
index 3ee55a1..43e0554 100644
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
+data the device wrote before updating \field{flags}.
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


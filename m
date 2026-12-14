Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209314;
	b=x4YuwrHEbJpR1SL0JuTBf9CLv9oHuuC8DaTtAxazMUfbFYNyB2+U1TAEFIFqniFfsBN/
	 MNQCuEDZE229bqHp/mHjf34gg/oREsjfH5xwNILHDqGPhDmHnmPdh8inqRM05ODncAIfS
	 OpodpO9QlpKud28j9w9IiAhnwFU9vTpzQ1n0XO2Nvfl8b3lVM5Q9MWa56RwAwkYzMAlVw
	 jSUjSNOhVmBctLB+E63vSHe1Gvn0VUhswWYlmULf76vDrSvPxkR2T5nU7a+T5kPPOgQ0K
	 r4mbPFiIAbdoyBdY39eARQuN6D+tpInVL+/cmC2eKG7IV5cjZkPJhac1JmZY918qtJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VhCJ8r31MJdfy9A+zFBIww7vd0XTY+PayrOZjd0I+CY=;
	b=RAvn9SzN8lqK8DzPGsmhQG+fbCDk8b11Peq9XnL4ILa06JtaJBa/LVf2qT2iEtnZRuQ9
	 PIreWIzxhLaJmx5tI4oJh6vvtIKKvYj+F0qaWCKDpfFT6ELGGwLVl9dH4bha7I2rcRPs8
	 nSEmzC1kx2SA9UaMM1WAvi+HUD+FxmYCq6Q0dGBQXFABuZ+f2pLdqbETwLpyKOG2Etlqp
	 IGUuWFV+dol10X2MGVgADEeiHT4kVP2wkq62ulUccGk27GxWCKCEQ2QlM1H7zHRAKr1Zt
	 gF0D8I/yMdY/qQ7/Pvb1Cqc0RKppcA4bzsrjXDgY3vt1UTtN0eAzspfSBMUKZBmp2kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cs4JfVEA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984C5606A327
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 00:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cs4JfVEA
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c35e4760b6so5335a12.0
        for <virtio-comment@lists.linux.dev>; Sun, 13 Dec 2026 16:48:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797209312; cv=none;
        d=google.com; s=arc-20260327;
        b=lUINw8x5RJ5QOhJquRbNeUrMDRkZHnYAf/eUsjTRdVzsLEhNbIUTUveI3TQE5Ogyen
         MMWVZTba1cbJ4ZFrU/sP7V8sxmNp/dDvXezazWM/HQkROJuQZfxew522fDXs1yXjpStf
         pnp8zcOboQJ/qthRO4zPjw1uKnpNBV3pHeISIkq9FfuyEbGqkOcAT89OEbJK/AZSMA0s
         +bME/i6I+BEPtWi0oPfwvfdAt9bUPc/DGbXVTBR8or0D/nhbcTOCrLn/Dz5HTBE7DJqs
         PdfbPn4IJS8NlR/hW2rObasVMMJzmL4djvrdoYMrn5lGHa0/6GmWn25jSbi89fJnG+5m
         OiPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VhCJ8r31MJdfy9A+zFBIww7vd0XTY+PayrOZjd0I+CY=;
        fh=CX2JS+2WCWF1Ny+HIQnhyvcKOkKB4erUwwV4eucBve8=;
        b=X2JD/2Fl1nyJJfL4uDBgtmlHzvatbvCa5kUsPJtr/wVGzENtf3EqUJWdkcYZO9/9AL
         odoRre+guhq5VluOsZ6JvmcFYs5N/2lW7TqQFakCjmpszrtn4Yo2akaH1fDpt1VLJZK8
         0ubYhVKaTb5Cn2PVy9YxV6C0yiHVS7KT4hyMMrRviT9OzBoYD1OrfI8FHjYUwRjySxfA
         fXDsghHRpRyrjrHFSkX2vj0SDoYhbzm5hvuR//uNLP6473UZ5IvH9jsiUOJAJ0N/tyje
         jVidP6u42SDKDPWmCgIHEXyoMOU3vEesfWRAWm5qfgLxamd+PztkvaxzZNzwqpxlw6OX
         u5cw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797209312; x=1797814112; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VhCJ8r31MJdfy9A+zFBIww7vd0XTY+PayrOZjd0I+CY=;
        b=Cs4JfVEAgx/xfUi2OlVoW8+jfQ4AtahS/QGTgiYjjx9WZXLOu0kyh4oCizG195YrZT
         pFkPo+C7kOMlXDGGEBYyCcpVTZRMXKx/9DopltLwxmXWGKICKiYChenjUiserP6px2wl
         a1t1e4Jc2X/PgANPkT3aLeX9l4XAC+hdM9E8MFGccXZ7f3s0nSeh1nOOzHxhIhvBrUcc
         5M1Kn68jpdMXj+RDD++RLxiE6Bg0lgLbsfn/PI9sRm4KBhu0uwEuh6wvR4ZPTn/qY5CA
         lWQ4btfFNYxAPtIWCsruD8aQMJW1D944BDXq3Zbs7j9tVVYbk9c4wGwdJeiPDaev5vXQ
         iBeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209312; x=1797814112;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VhCJ8r31MJdfy9A+zFBIww7vd0XTY+PayrOZjd0I+CY=;
        b=Cp4WlMHb8lN7eP8t9X03E+8S0T60SjPU/tnk1My4GzJMapeLJBZ9fcM2Ocq3RIuX0U
         Vd0J19Ly6ev8im1OZjNgG/6pYIX3KGG2Xzg82RbQIJL98/qkZzAy3basMgPtT49woV/Y
         G3trK/m7f45Esp3zwAyIuXa7HHzdQqeM5S3XW2qk4FiSZdy4dSQ4VWPEK6I2ulhNCFjr
         50ney6FafcPu8LMogmfimrF9yit+Zq/bHPM1/4bX6zNt2jpGZ0WGm8U0fzeaBsvGam9d
         qRjxwS4rEJmdk6Yowd9CCn4KBqVSQx6Ld37YpERd6iT8k+7faJp4afxulvl7MQVgAzrW
         cfGw==
X-Gm-Message-State: AB4q+uFH5rL1nGDVvYDCfDV3MEnl+02FezVXyWsOuz0Av/8LRa/NDVI7
	km8kcYY2XAV1MXjuDl4b7F8K8K/mVrX+CURAamSrDH3xEWh9/JBJq7/P8eOaflebAE+Ai1UU+Hq
	CPup1zKeuUUYEJ6c5JeUWbkacOorjSjl+tqozAJiqU0jhQOzfJRF32I+/Mgc=
X-Gm-Gg: AZFdTZcm74N77/fSYbFWH8iAZbYkXIRk4d1zVsi47P6gYQAE5Y9JKVHCPuQYgVcr8AW
	qjvTNz1psXVLHmGY9HgHS13E6BW6H6PnnlCJAiLoZC8FhZWDLHlZrqW90n4WYdr5vzHdEXRnGxV
	xk0LWjGHkpyLh8t+U59c9vTwBFO2A4PMTGwvj7TWK7yfMPCEgKp0DyJX6/yK2F3DGfxtZ23bIl8
	awWb2sMxThkvl1Llqa0kY6mWb3z2FGHoyFvvQdA6xadJiZnQz7xsULEpauMD0zVjNOGCbDBy+Jf
	q8X+MMMSbNbRY9ATDrac9UxU/c70NUs+TyimnuzsIs5656D7ozFwpjnwMbrcZ16/QfI4KHfZfAp
	Y37w+N1Yejy61ughs4r9qakd6RYKtEEf01pG5g+b7OLG6/3dJR39KZ/b+NWQI/CpnlZNZ97rEJE
	6Tiv0/4EiBct9j
X-Received: by 2002:a05:6402:c54b:b0:6af:afce:184f with SMTP id
 4fb4d7f45d1cf-6c2e0329c1amr52538a12.3.1797209311556; Sun, 13 Dec 2026
 16:48:31 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211074338.395732-1-hattorij@google.com> <20261213044611-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261213044611-mutt-send-email-mst@kernel.org>
From: Joe Hattori <hattorij@google.com>
Date: Mon, 14 Dec 2026 09:48:20 +0900
X-Gm-Features: Aa3M54rlHj7sF-EFXqXSBr4kdSMPSO59gNg6RYfZsIT5_vKTPgA9w5oytcJKX7U
Message-ID: <CAFD4b0iW9TqdHy6wCTF+jRtvGtbzpH1gCsOnumjcgvmDWyv+EQ@mail.gmail.com>
Subject: Re: [PATCH v2] virtqueue: require a driver memory barrier before
 reading used buffers
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: virtio-comment@lists.linux.dev, parav@nvidia.com, keiichiw@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:48=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Fri, Dec 11, 2026 at 07:43:38AM +0000, Joe Hattori wrote:
> > The spec requires driver memory barriers when making buffers available,
> > but not when receiving used buffers. Without a barrier after reading th=
e
> > used idx (split) or the flags of a used descriptor (packed), the driver
> > can read a stale used entry or stale buffer contents.
> >
> > Add this requirement for both ring layouts, and add the missing rmb() t=
o
> > the split example, matching read_memory_barrier() in the packed example=
.
> >
> > Signed-off-by: Joe Hattori <hattorij@google.com>
>
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>
> Pls open an issue and request a vote.

Thanks! Could you please open a voting ballot for these changes?

Fixes: https://github.com/oasis-tcs/virtio-spec/issues/253

>
> > ---
> > v1 -> v2:
> > - Clarify in packed-ring.tex that the device updated flags, per Parav.
> >
> >  conformance.tex | 1 +
> >  packed-ring.tex | 6 ++++++
> >  split-ring.tex  | 6 ++++++
> >  3 files changed, 13 insertions(+)
> >
> > diff --git a/conformance.tex b/conformance.tex
> > index 9af31e2..d10d093 100644
> > --- a/conformance.tex
> > +++ b/conformance.tex
> > @@ -101,6 +101,7 @@ \section{Conformance Targets}\label{sec:Conformance=
 / Conformance Targets}
> >  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / The Virtqueue Descriptor Table / Indirect Descriptors}
> >  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / Supplying Buffers to The Device / Updating flags}
> >  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / Supplying Buffers to The Device / Sending Available Buffer N=
otifications}
> > +\item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / Receiving Used Buffers From The Device}
> >  \item \ref{drivernormative:General Initialization And Device Operation=
 / Device Initialization}
> >  \item \ref{drivernormative:General Initialization And Device Operation=
 / Device Cleanup}
> >  \item \ref{drivernormative:Reserved Feature Bits}
> > diff --git a/packed-ring.tex b/packed-ring.tex
> > index 3ee55a1..0579724 100644
> > --- a/packed-ring.tex
> > +++ b/packed-ring.tex
> > @@ -729,3 +729,9 @@ \subsection{Receiving Used Buffers From The Device}=
\label{sec:Basic Facilities o
> >          process_buffer(d);
> >  }
> >  \end{lstlisting}
> > +
> > +\drivernormative{\subsubsection}{Receiving Used Buffers From The Devic=
e}{Basic Facilities of a Virtio Device / Packed Virtqueues / Receiving Used=
 Buffers From The Device}
> > +The driver MUST perform a suitable memory barrier after reading
> > +\field{flags} of a used descriptor and before reading its \field{id}
> > +or \field{len} or the buffers it refers to, to ensure it sees the
> > +data the device wrote before the device wrote \field{flags}.
> > diff --git a/split-ring.tex b/split-ring.tex
> > index de94038..27a1c9b 100644
> > --- a/split-ring.tex
> > +++ b/split-ring.tex
> > @@ -473,6 +473,11 @@ \subsubsection{Legacy Interface: The Virtqueue Use=
d
> >  The driver MUST NOT make assumptions about data in device-writable buf=
fers
> >  beyond the first \field{len} bytes, and SHOULD ignore this data.
> >
> > +The driver MUST perform a suitable memory barrier after reading the us=
ed
> > +\field{idx} and before reading the used ring entries or the buffers th=
ey
> > +refer to, to ensure it sees the data the device wrote before updating
> > +the used \field{idx}.
> > +
> >  \subsection{In-order use of descriptors}
> >  \label{sec:Basic Facilities of a Virtio Device / Virtqueues / In-order=
 use of descriptors}
> >
> > @@ -728,6 +733,7 @@ \subsection{Receiving Used Buffers From The Device}=
\label{sec:Basic Facilities o
> >                  virtq_disable_used_buffer_notifications(vq);
> >          }
> >
> > +        rmb();
> >          struct virtq_used_elem *e =3D virtq.used->ring[vq->last_seen_u=
sed%vsz];
> >          process_buffer(e);
> >          vq->last_seen_used++;
>
>
> interestingly, if we did:
> int idx =3D le16_to_cpu(virtq->used.idx)
>
> then here
>
> virtq.used->ring[idx]
>
>
> would only need a barrier on alpha.
>
>
> anyone, we don't need to optimize this.
>
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >

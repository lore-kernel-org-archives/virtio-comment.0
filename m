Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975137;
	b=s0wk4u4pCBPrxtgFTHPhfVgNv3LOPGe3T9nkAMyG6ERvaIXNOkPqaksQZd3pk/DeCts+
	 jM60F0zdg6lHw4mP2nbMgs/yjTcUsfNJdRiXFyWck6QnHPzlK2BpL4c1OoysRb55IjvjU
	 L5vvUb2eoFBfIkokyzM8oQmgISuTLihw7b8ZZMvnA7saKCSpn81UdXOhLC7zWt2KmyWmr
	 BlJnu+g1DbCCZt96LWCgGfRGro844E2sR9ImLnB9N2aB6wkIkpYCIpSzglSkqiYIgw9vC
	 RKu7IdGtM4Rbah60DIP2RSp7sKYIvtalF68NF95pl2WpW8jwtYqQtTKcHarvPHz5qCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=s5yKRSRoLYuK6L7GatX+AYweEfqbnpTE2ke3Etlw+/w=;
	b=yPb/TlU5h8OsxJ4k/KnPP+n+HnIkB+sARP10AK9lu4l3dDjbBMmLTiK6ePuPRzibWBjL
	 +Jkr/7WecT8tmNLh0wXc0LqBmjv9WFaQoL+ZR4x4MsAVKYUdwmA31HYCvfdZgcQeHidIO
	 GGznzbEFN7oSyVFwUl521KdsK6RGWiEPG7g6TX4RkjwFAc6Sw6wiQt+bJ5ZZP7LFomiRL
	 mRM+m/2b3vQ/OZzf4KAtGcp77zfopymcihRkQ8G3A43XD30epNgZajMPvAClwvV0Bec7b
	 NWji8vy2aweKbqx2qzTV/dmXfMbs6vVwL1aPg2URzUFkYj0NhG1S+rP2XDdAMKrfptA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UXxUBVA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F667606A31D
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 07:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F667606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UXxUBVA4
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so5497a12.1
        for <virtio-comment@lists.linux.dev>; Thu, 10 Dec 2026 23:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975135; cv=none;
        d=google.com; s=arc-20260327;
        b=mHUid3QptXpP2I6szmEGi5A0IVA48z7xxJ5njxFEtptgXJxUlPLhwVANpDfUCjTha4
         YNtx+1bX1C2pEO/ASoxx16BAaXXcSYJEa7LwfgPDqU28B9JdG9bVl/RgThGAKAPEEgee
         ij4wmL8UeDEfyPAN5C8t/t7U+vAE1ENoWs24VbIYU0wfgG58yaYVAv7YGZhkBzqERK6L
         LuEFhbQAKiBDs8lM5cGe+V6Hq+l5Wi9e/so+jBcoP0ucCBLQFWouXudUsA+RMZ0O0v7F
         yOLkS2MTDO5nXbFcP0ThN7oGbNnSeq+uOXm+Vg9YHc/wESn/y8wIIIfwxQ8f6ePjPJD3
         kTSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5yKRSRoLYuK6L7GatX+AYweEfqbnpTE2ke3Etlw+/w=;
        fh=OyvJSF6ucCVrUupT380jqkanLyIshlFjyYWXJUcM0k8=;
        b=AVVrFU366UiArIV36CMgfLf6wUTOd0MaeTzQx7QALLoD92FGEO70wamJPYkXOaTcZM
         JfWH8tiKVX8qbpsUvzN1p+y21oVFelEJuw/NQBgHuBatqktNU18VNjJk650qRXp/icfh
         eD6+/Bjph4AOiH+yabBHb0LOm41HYLLvrZpcAeTEtrKBNRyX4RV/9kgyknrjVl+xX1ik
         v70OxEvm0kYh40bAbgSpySQX23/OlXCZpFix3H0dhaCZDMmBI87lgCSOThx0CbJyfyvj
         /MANIbOCwV2VuMmFZbTOQ6Sudlc48KLJ10erspESAVZ4aisY/oL1oynSjsI30twkkiKv
         PCMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975135; x=1797579935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5yKRSRoLYuK6L7GatX+AYweEfqbnpTE2ke3Etlw+/w=;
        b=UXxUBVA4etziO1xyfACa9Tg0AfMo9Bys1A9wSxPZhH8EUVf8faDeX/abxCjRD7ZnOp
         3awbdHy5OiJDPL0LjHXNNeM4364sR5JBt//QH+ES4QjPdg8x5zcUZexLcvs45tRFDC47
         TFPCO9/orWM32OeyLVwD9T9bADpn+ytrVYR4WaP7M1qPpou71cv0OZaFJ2VsP5Vr4t34
         8LVrJQsQFW3e8NI5PA28ji5D3zj9dYtsfmsKVScuGZjzIj/LMSyTih0MZJDHdD7moyUz
         yMe4zByGvpBaHAZ8tbf98YTQkVZ+ZYs4l+wPmwPREEsBqRgdHte47ZuLwrHQGxJ34aJB
         7VbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975135; x=1797579935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5yKRSRoLYuK6L7GatX+AYweEfqbnpTE2ke3Etlw+/w=;
        b=yaleqT4Lz32A/Y1l3y/CnspMNrSlmLEhG5UXUSnXqeEqlw5w9YQlLiAtxFAwxsAgFV
         ROHczJ5slUvTkRwxJdM4Qhp2QOcKvp11jjwHgSLZ4weXr34l/iJ/qrehMzoeiT53W8kG
         i6BocPo0457nUO2UyPmr2UZLfJnrR+TkUXtnC1XmTpJAmgLQI/2hiDz9DDi3DpQtYwC6
         ke3djgosx7TuOMG0mCCVa7K/U84sr0TRpP7YJCD+ITOHVvazmvINMDuLCWrjnVM+EakS
         RA8IdHZP0ciJWfKjrptGTnTjwJdA9XDOEM2nf5RBLSwU15Jtn5URi36FOXAHckXcgKK2
         ParA==
X-Gm-Message-State: AB4q+uEyYWAcU+EnilkQ7HWgqhRw0xiLkHitwuOnlIk7lt7mkU1le/Xl
	z3IFsNrOYVioK6KCIpJ72pqCCtuCnYRdRnBkQYTQPHxQcPSGdvHi3xR8jM7XoOiF606ZLkLk5MS
	WZn1hwjJT0fRnN80loYvn7HUcIs3PB85kDb2KZN45
X-Gm-Gg: AZFdTZetcRh9DZXny38ZtTTQZKAUNF4bfo5DZjphIpB+5RtIbsqJ6bLcNpSyKfllw1t
	GM+mXM4Ltzcd6ipdnq6a9ykPHGee6k6gKI/JNu+XiR3fMTQlFBflYdanJ9PlopuyFnO+mrsEheX
	Ue8JLls7/jwAx+Qdj9LKwpZcqwrIrNV9Gjj8Wzi6MtzauxvGDgZvzXUaJPJMWvq/MepmGoSwvqP
	EwM+2jkcgUtPsrau78XNSQAmaxFNbp9mp1sqoZsLVs5xs9snP/Z9/Xiln4NcX4ceookNZ3SsomQ
	Nc7YwSxc/wJo9FKzbvCdl812kke42xmU0LUZhVrbNlZMc5hvyBAzV4AYJA7Yxhaqovid+q5nPC1
	iS5h7ETqs1LSCwlf2GHsSMVx7XZXuNu5Wb5i1O76wA+SRMFeRUPFdE8WPtX33Cpu9mLxLOoBXDE
	TwKAhvEoni7k0=
X-Received: by 2002:aa7:d84d:0:b0:6a6:7385:3eac with SMTP id
 4fb4d7f45d1cf-6c22ee68ed6mr5591a12.11.1796975134888; Thu, 10 Dec 2026
 23:45:34 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211055004.115165-1-hattorij@google.com> <SJ0PR12MB68067380B185F4709F2910DADC532@SJ0PR12MB6806.namprd12.prod.outlook.com>
In-Reply-To: <SJ0PR12MB68067380B185F4709F2910DADC532@SJ0PR12MB6806.namprd12.prod.outlook.com>
From: Joe Hattori <hattorij@google.com>
Date: Fri, 11 Dec 2026 16:45:22 +0900
X-Gm-Features: Aa3M54o36DlFOt7fv9gvwDdzuPOEIjt56X7Fl9dyFOciXvcYiBiSImTgipRdhvw
Message-ID: <CAFD4b0gv6grFV9_5NFtO+9-Dj12DHZ6Vp0Do=xEF7BvDKBkfLA@mail.gmail.com>
Subject: Re: [PATCH] virtqueue: require a driver memory barrier before reading
 used buffers
To: Parav Pandit <parav@nvidia.com>
Cc: "virtio-comment@lists.linux.dev" <virtio-comment@lists.linux.dev>, 
	"keiichiw@google.com" <keiichiw@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:22=E2=80=AFPM Parav Pandit <parav@nvidia.com> wro=
te:
>
>
>
> > From: Joe Hattori <hattorij@google.com>
> > Sent: 11 December 2026 11:20 AM
> > To: virtio-comment@lists.linux.dev
> > Cc: keiichiw@google.com; hattorij@google.com
> > Subject: [PATCH] virtqueue: require a driver memory barrier before read=
ing used buffers
> >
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
> > ---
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
d Virtqueues / The Virtqueue Descriptor Table / Indirect
> > Descriptors}
> >  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / Supplying Buffers to The Device / Updating flags}
> >  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / Supplying Buffers to The Device / Sending Available
> > Buffer Notifications}
> > +\item \ref{drivernormative:Basic Facilities of a Virtio Device / Packe=
d Virtqueues / Receiving Used Buffers From The Device}
> >  \item \ref{drivernormative:General Initialization And Device Operation=
 / Device Initialization}
> >  \item \ref{drivernormative:General Initialization And Device Operation=
 / Device Cleanup}
> >  \item \ref{drivernormative:Reserved Feature Bits}
> > diff --git a/packed-ring.tex b/packed-ring.tex
> > index 3ee55a1..43e0554 100644
> > --- a/packed-ring.tex
> > +++ b/packed-ring.tex
> > @@ -729,3 +729,9 @@ \subsection{Receiving Used Buffers From The Device}=
\label{sec:Basic Facilities o
> >          process_buffer(d);
> >  }
> >  \end{lstlisting}
> > +
> > +\drivernormative{\subsubsection}{Receiving Used Buffers From The Devic=
e}{Basic Facilities of a Virtio Device / Packed Virtqueues /
> > Receiving Used Buffers From The Device}
> > +The driver MUST perform a suitable memory barrier after reading
> > +\field{flags} of a used descriptor and before reading its \field{id}
> > +or \field{len} or the buffers it refers to, to ensure it sees the
> > +data the device wrote before updating \field{flags}.
>
> Since the driver also can update the flags, a minor edit below reads more=
 explicit to me.
>
>
> The driver MUST perform a suitable memory barrier after reading
> \field{flags} of a used descriptor and before reading its \field{id}
> or \field{len} or the buffers it refers to, to ensure it sees the
> data the device wrote before the device wrote \field{flags}.

Makes sense, thanks! I sent the v2 patch:
https://lore.kernel.org/virtio-comment/20261211074338.395732-1-hattorij@goo=
gle.com/

>
>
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
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> Reviewed-by: Parav Pandit <parav@nvidia.com>

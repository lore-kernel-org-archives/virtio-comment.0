Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797287633;
	b=aLEKdC6Hkppu8cIBkb4J79oXB7Mjm7PhWqoYbohT3xzA/EVcAiv+zPuIrx9zWjbKTSAF
	 kwwlE0N71S+V+hnIcm+RoKepPI4/2m0AaiRQ4AfG7kSafqSWLWfZxhN/BOguqLimb/kIf
	 n59RS6ORIXEnlxkrjniFPoaA05OWQ5/LkzUPJvDGhhp8Iik4OR3hpT6zaj7u/M05uSgmc
	 56/mNvHs4lr01byQDpFrMGQvOIpDvoCka333UjWFe+gkFfXSr4X6L0ptdJpCXlsEzB8Oh
	 RIEXfHYyRoFq95S7J8ZM16i8v5+njQKxOs81qsCAlBorGveVu4qikd6I4KhiInS9X2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=WfQePyhlaDNbZmmSEOcS+PZ6ig2a9BPwSo3miSLXFmQ=;
	b=rMbd9BqWMZCS8OOukKatoHcWBzT8cOtqyt7O7CUinaLNaotfIIrHXCS7p1j4UjCWOH61
	 Dj8H1+M4IgzmQUuQRVGw+Pb5lCtIkAq5WHwxpJo/kOItS4H5u/3jdDJ1rMqdayIhg+MgD
	 ydwY0n5vxoUUOtmmDwAIyQKh5qhQWvW5UTZLRroiMzC0mQgZd2ARxbwo5NA2CC7T8bheV
	 0bPI9hnxu8edeC/PPuBErxUxjgZYB+tS2Ug1dp43EQvsYNFvZrlHmS6GC7i5wmJtCHYhb
	 UGN3IkR39HpzLC2n0AuBKGR6wQqw/n8tVxKm8CZkmFTm/HFUWaIE1YgaJXRzx4bJXlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fWDnWF5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F76606A322
	for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 22:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fWDnWF5F
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-194d0c31715so3312c88.0
        for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 14:33:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797287632; cv=none;
        d=google.com; s=arc-20260327;
        b=EmBTWrtSdsIV+wdUA9vlovTxXv0/+Uipy8/KXg/zsfNQkbJnamsrCOdYl7JOlOMhrM
         Bm8qJuoT8oHqEk+j8UGAQyBf/gQXvN8KIPqGmIHI9UoY8m3hr0AkBSMCOTOOv58uh2Tt
         YRKkFW5gdOezay1GrvybANlVYv4h2ofoZeZk5GpXdGy8C1Ddz+IPBbrFyJy3GMfqi3sF
         mJRUNA5aeBAEt8X820hquQ7Igf926xoHRlF+2TuGuVT7q2u6UboXFR5brqh46DXbY5nd
         yEfMeWCMa9h1eApngtzBicSTOrPa8lUjRFsrm9ViVlssvAMj5LKgDBv9ALSWmKy5mEY9
         8JHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WfQePyhlaDNbZmmSEOcS+PZ6ig2a9BPwSo3miSLXFmQ=;
        fh=qBNmWGTVM/YtZfRhh16BMN3IYaEUfOPBVHMMpgQ8E+c=;
        b=RuqEAVT/7EUsd7+fxg6P92K7EytnDZjYYnkZlsSEdbuZN6a+Gb0iuda9jptBD5dKV2
         9opBjJtvOWNN6xU3g3c26H7inyy80HOhhT54QSiitvpnQGwslvE0p0KRNpKKa2FxI0Ne
         4R3N20e/RwCCGNm4i5rlLYkfHkbM83xcUu1qT5uwMDpqN7EaeW8toI/VyfogGpJXDjz0
         tNxmpbi91WeSKC+n5cqOhj8/UWp5dFDG6aYBd43FQeNtmT+iZaiqa7RL2bLlgwvv+DSX
         7wTo/jmImlmNZ+OceSblEfouQdyl3G2rbd7ex0AvGo3cZANzYKP4gk083w9q1CtH2hNX
         hs0w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287632; x=1797892432; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfQePyhlaDNbZmmSEOcS+PZ6ig2a9BPwSo3miSLXFmQ=;
        b=fWDnWF5FrKj/2OTEdL9uTYkosbbbyw8Rx/OS8xAkc0CK258QjzTDzfcFKbA2OG1XrU
         3sDt+bENZfauaA4G+HCmSsi0zek8nJs0PGIWvmZh1JHqH02N1bmabke2CbUtYewTx5pQ
         aExOP905RqOYtMtAh90iOyzhgXuINcN+uA0D90q70kaQhr4f/P0RlzHYsM7JOXprf0wc
         su5NVm/uJ1QGyzOVc1pCIvf3w+hXXfaOOLOstJBjagnFFxoqTovK+UYJP3AMPtvMyJse
         JoY9m49lF9Av71OsKBfO2p2wjsHo8dEr1Um/w92xARAleSDrWeif0H9OEKw01FVvWANn
         ypEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287632; x=1797892432;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WfQePyhlaDNbZmmSEOcS+PZ6ig2a9BPwSo3miSLXFmQ=;
        b=s33HBiESyHQ0FbEcThBBFHLaoRyLk1TiKs25WB2wEUDJiIEGYNUyQ1mFwLmFRkReBy
         DyeC/LqbS2ysLcEJCABLVf9sEbNgdgEgwN6YuLj6TjnLg6G0LyZnwj1EwMiBi9olMdJy
         c+U0/2fsVSz4cBSyo5brxpeB1f5avW2/ctajGW2E6TVjKJCed987LBhk2T23lISxaWMj
         HyY7oLih93tQivQD8zfYMAtVBmWPcZsvD19hN90fH4QVeO/LrOmVbY6NxyKc11KLmsN0
         DQGICpxSKyBFFE8cmbqVFE3BWEo6zGiDp1KzFCqgD9GhcgukDWpbsN0gEpUWq/oCheLw
         OWkQ==
X-Gm-Message-State: APuU4Z9xFwYUM+Qxs5Q8DpKWxJI5XRWGJDp4LMm5TX16aOrr9zJHfzKu
	+a4HxHPj+ZcCq1LROQN8sF6JDxAn7dLG5aCKrttkkZrGJfSwFxV3448SU7lD48ibP10xW+yghPW
	ozMgnq4GIXZIOxApSfWQNE2QCj1bJJZdY7TJB11wH
X-Gm-Gg: AZFdTZc+UQm57tkCwqv//UoJBCN9a5vPUaq/r1ZlSLsFquskDmZrqbfRf/IBitx4O5w
	E8NCyQmGiiReCS+zbIg5nT4R2TIviDOAiVEd0uHq0uPP1rYcxaEYrATW7LxSWeeQUuntWSukDj1
	jWvFhrixH0lcWopOXp0+G+ii1qjx3WVZofPJLdq7xYH7E2BLytIQxioyizr4sM0uytZaFlD6mUk
	wDTW9KLhC9CrchDsCvp9ckDN13MiazGMmJ3PCGkv9WUcNWSSWfi595Xev/zN62KMpd6YMbws74O
	U2B9ZXrzCKAtex6X+TNEkBKwIfzkir7KFq8IUnQpuL8vs1MCcYnzdidjPvZww59Gmtl1rt+ebY6
	9swg+5dgnslnarHnVW9T68+P1yT2jK0jt6vtMIknHubPPzZz0pIirF/X+avL8HOoXFIXYqzeUcL
	6n32tRLoWEvaPI8pC3bOCLyAea8OaQ1L0QoPIwVwYLB2nILauef9IVDt5wt92PQkcscs12QDycR
	NIKXaeCxiFKWITn1hpkOl7RekBEYa6J
X-Received: by 2002:a05:7022:6b91:b0:137:e62c:421c with SMTP id
 a92af1059eb24-1b780fa35c0mr288229c88.4.1797287631054; Mon, 14 Dec 2026
 14:33:51 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120192838.1171099-1-keiichiw@google.com> <20261124203511.GC1934447@shajnocz.csb>
In-Reply-To: <20261124203511.GC1934447@shajnocz.csb>
From: Keiichi Watanabe <keiichiw@google.com>
Date: Mon, 14 Dec 2026 16:33:38 -0600
X-Gm-Features: Aa3M54oLZ42mHU1-jlZu1fzf2_jtMDy69N4OlBbe93kWZ75UZ8h-QM7m9o8qWiI
Message-ID: <CANb2CJFYZhUpf-8BnSYSfJg_GyoqrvYOq8vyMUhx1AmOdAgFYw@mail.gmail.com>
Subject: Re: [PATCH] split-ring: fix inverted empty-ring checks in receiving
 used buffers note
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: virtio-comment@lists.linux.dev, hattorij@google.com
Content-Type: multipart/alternative; boundary="000000000000d0101c06629fa297"

--000000000000d0101c06629fa297
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks! Could you please open a voting ballot for these changes?

Fixes: https://github.com/oasis-tcs/virtio-spec/issues/254


On Tue, Nov 24, 2026 at 2:35=E2=80=AFPM Stefan Hajnoczi <stefanha@redhat.co=
m> wrote:

> On Fri, Nov 20, 2026 at 01:28:38PM -0600, Keiichi Watanabe wrote:
> > In the Receiving Used Buffers From The Device polling example, both
> > comparisons check `vq->last_seen_used !=3D le16_to_cpu(virtq->used.idx)=
`
> > instead of `=3D=3D`. When unconsumed used buffers are present
> > (`last_seen_used !=3D used->idx`), the loop immediately enables
> > notifications and breaks without processing any buffer; when the used
> > ring is empty (`last_seen_used =3D=3D used->idx`), the loop skips the
> > re-enable/break block and reads past `used->idx`. The snippet also
> > mixes `virtq->used.idx` with `virtq.used->ring[...]` and omits the `&`
> > address-of operator when initializing `struct virtq_used_elem *e`.
> >
> > Replace both `!=3D` checks with `=3D=3D`, use consistent `virtq->used->=
`
> > member access, and take the address `&virtq->used->ring[...]`.
> >
> > Signed-off-by: Keiichi Watanabe <keiichiw@google.com>
> > ---
> >  split-ring.tex | 6 +++---
> >  1 file changed, 3 insertions(+), 3 deletions(-)
>
> Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
>
>

--000000000000d0101c06629fa297
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div class=3D"gmail_default" style=3D"font-family:ari=
al,helvetica,sans-serif;font-size:small">Thanks!=C2=A0<span style=3D"font-f=
amily:Arial,Helvetica,sans-serif;background-color:transparent">Could you pl=
ease open a voting ballot for these changes?</span></div><br>Fixes:<span cl=
ass=3D"gmail_default" style=3D"font-family:arial,helvetica,sans-serif;font-=
size:small"></span> <span class=3D"gmail_default" style=3D"font-family:aria=
l,helvetica,sans-serif;font-size:small"></span><span class=3D"gmail_default=
" style=3D"font-family:arial,helvetica,sans-serif;font-size:small"></span><=
span style=3D"font-family:arial,helvetica,sans-serif;background-color:trans=
parent"><span class=3D"gmail_default" style=3D"font-family:arial,helvetica,=
sans-serif;font-size:small"></span></span><span style=3D"background-color:t=
ransparent"><a href=3D"https://github.com/oasis-tcs/virtio-spec/issues/254"=
>https://github.com/oasis-tcs/virtio-spec/issues/254</a></span></div><br></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Tue, Nov 24, 2026 at 2:35=E2=80=AFPM Stefan Hajnoczi=
 &lt;<a href=3D"mailto:stefanha@redhat.com">stefanha@redhat.com</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, Nov =
20, 2026 at 01:28:38PM -0600, Keiichi Watanabe wrote:<br>
&gt; In the Receiving Used Buffers From The Device polling example, both<br=
>
&gt; comparisons check `vq-&gt;last_seen_used !=3D le16_to_cpu(virtq-&gt;us=
ed.idx)`<br>
&gt; instead of `=3D=3D`. When unconsumed used buffers are present<br>
&gt; (`last_seen_used !=3D used-&gt;idx`), the loop immediately enables<br>
&gt; notifications and breaks without processing any buffer; when the used<=
br>
&gt; ring is empty (`last_seen_used =3D=3D used-&gt;idx`), the loop skips t=
he<br>
&gt; re-enable/break block and reads past `used-&gt;idx`. The snippet also<=
br>
&gt; mixes `virtq-&gt;used.idx` with `virtq.used-&gt;ring[...]` and omits t=
he `&amp;`<br>
&gt; address-of operator when initializing `struct virtq_used_elem *e`.<br>
&gt; <br>
&gt; Replace both `!=3D` checks with `=3D=3D`, use consistent `virtq-&gt;us=
ed-&gt;`<br>
&gt; member access, and take the address `&amp;virtq-&gt;used-&gt;ring[...]=
`.<br>
&gt; <br>
&gt; Signed-off-by: Keiichi Watanabe &lt;<a href=3D"mailto:keiichiw@google.=
com" target=3D"_blank">keiichiw@google.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 split-ring.tex | 6 +++---<br>
&gt;=C2=A0 1 file changed, 3 insertions(+), 3 deletions(-)<br>
<br>
Reviewed-by: Stefan Hajnoczi &lt;<a href=3D"mailto:stefanha@redhat.com" tar=
get=3D"_blank">stefanha@redhat.com</a>&gt;<br>
<br>
</blockquote></div>

--000000000000d0101c06629fa297--

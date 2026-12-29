Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560030;
	b=1rQzva19IrlDZLytKngNi73llfjqI3rwhpC8PGh78Cga4558zJuCYbWO0k6mrd+PBVkU
	 ubEAaBUnX34hVJDI+Gpbb0lQIZ8SALwetTM6g4mwKYsRPmd8G3Cd6jDHRKRbI6s7S04ol
	 6OlQO6z8VZ0gxucF0pYPu0Sx0yk7stV499SiKo8QdvpVYtoRm2P6qONZx24e4WLoHFlQ+
	 edJj1BtS6ayvootG6tT1AjD3QJwG+lAgJfFL5vDZ8DINlAUWG08MSs+2srnsjWV+3WMnE
	 x5GzQjx9EVhcREgPyaOMHuGMCOCkn7nfPnRMM8s1w/SeVCxRCjh+v5cq1P6PdfF8gVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560030;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=JCpWn3gzfMBmJNsM0PH4TMHst8OUD9/Q6aTIS1HCgcs=;
	b=uETPappX99EocT8Qx7Jogl6OvGd9xFKNF9ZX5qvT5PEDinXFTSjI4cUae20xkN48X9Zl
	 i4p6irIdkUm3UPjjvMkaZ9Zj27MVyDCtnSlyWe94HIpwB1KFVvCNLQ9ssm5WiQa1iPIYm
	 7RJOln3A/TuX5q1muo9nZ99rcwiQ3yDNkK8R1pIgHGuzMsWk8Fcv53DoM/Q0o6aKgJwbe
	 d9Q2ycsBDkF+8DL25bp6j2pqEmvFohRvi0yF85Vv6EEiRw3hvWpvoRQOkklYzNsmHhKR+
	 9JIulH7eOnf+K0ZFhGxKqtbR+x3R2xcHIPizMVaRI7lsdElwthvrxxNyR4sMpdV4bDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PtnD9Z27;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA62606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 16:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA62606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PtnD9Z27
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798560029;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JCpWn3gzfMBmJNsM0PH4TMHst8OUD9/Q6aTIS1HCgcs=;
	b=PtnD9Z27VL3yRKX10EzIA5BafDcNckkmK/LsTM+3Xa3oamYPUVFASDjMAiNPKA4m1O9cke
	UWI/gA8UrRVFn9ouSvZja+ToCCWEvq7mGiDZ5Jm1xJKLFJDyje/4LmSYtsmdVZfpcWEuY4
	/v5f29QiuX2dpsd1hLCqQEv29C+hKBw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-323-zJamuY6qNKuwMVbp7-TRqw-1; Tue, 29 Dec 2026 16:00:26 +0000
X-MC-Unique: zJamuY6qNKuwMVbp7-TRqw-1
X-Mimecast-MFC-AGG-ID: zJamuY6qNKuwMVbp7-TRqw_1798560025
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdd3968dfaso43290475e9.2
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 08:00:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560025; x=1799164825;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JCpWn3gzfMBmJNsM0PH4TMHst8OUD9/Q6aTIS1HCgcs=;
        b=VEj01VR4/4mLzc3RUXd/sRHn7vPAJhZUfy9RHxr/kDb7TRRcIy17J0e2I6zXw7JlEG
         iBDGHtYAWoLrmvrwDFqGcwCZkv6nALg1N3r4084mu1Pj/fSElH3/zX9+4uGB2bgjs/c3
         llsKixQjENEZ7vQkDhK2iJq/T5l2ptJvDm1cZyTNr5mORhyZdnx1W3rW2Io+vLYUpkeO
         z9HXYOPA2hncLfrktlsAvJA658DqVEiw9HxHmTWZaKyNLk7KIUFKxP9yKNaaQwoZ10Jy
         HlP66etzO3EhfVDSWbn9LLYQtEwIZwQYiEwNB0mKheSErr4fZDsofamIoITMzf9f1MwE
         mZiA==
X-Gm-Message-State: AB4q+uFwx0opjFTr8UxgpSd5J03xzppA+Bm67kunOW0aDXp+ev7fwXWm
	9U3B+dbC6MA/0gGGA32PpHDeIchEPCfsZtEMrBbQ3OD5uq05E3u2IQ3Wu1dq0MUo+2TDT+MjHsU
	VMb3UWWOMsCNULo1wSSJyg7nKpbFWxi3L3Vwt+acprM1vPYVkVrG5WBDWA9hAJZjMBpkIWu8uMu
	yZkhg=
X-Gm-Gg: AZFdTZelhSIZTif1hPrNsd6Yo9VX95CXDwP55gLILJq/nh3jE0mX+Mb+7NsM6mjKrXL
	6otVYtUDhOLG0O0xeiGhRHQgLXDP7xDieNN7jRmFB0WSyWYuCvGuPOKj9GnWN1ZLK/Ghp+w66G8
	CgrLHM7054Ox3a6sGO1XBCfYdu7k3cTm8c15oBC6cUblxIwVIJOx+XOewEhtnMRkKKjQRVFQDDA
	sR1efgK+8DLv/TGofLWcrJLV3f2CmCPhsUUwpoSc/gEnAQ3OCXd8R2ra6WMHi5vHpQBQIYQs+6K
	AAjE6iJ18bMaLiewjiiIjHE17UOstzGN7L2dpEiy5XYj2t89akjucOfxkY8Ck5l/LN/tZzK8g24
	UdYqEWABe1TndorfyMl92veVHhBNeGpQ1J5SwDmQ4y9pNIEm5NRFW3Boo
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr382343345e9.26.1798560025056;
        Tue, 29 Dec 2026 08:00:25 -0800 (PST)
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr382342915e9.26.1798560024692;
        Tue, 29 Dec 2026 08:00:24 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm810545035e9.7.2026.12.29.08.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:00:24 -0800 (PST)
Date: Tue, 29 Dec 2026 17:00:18 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v4 04/12] .b4-config: add project defaults
Message-ID: <azPZEiBDaDA-kzea@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-5-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-5-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5Migl2O8TyOo3aiFHkQ2EUSpniShufMyixwMu4GZkpI_1798560025
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:24PM +0000, Alex Bennée wrote:
> b4 is another tool used to apply and send patches. We might as well
> set our project specific settings here.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> 
> ---
> v4
>   - fix typo in link
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  .b4-config | 9 +++++++++
>  1 file changed, 9 insertions(+)
>  create mode 100644 .b4-config
> 
> diff --git a/.b4-config b/.b4-config
> new file mode 100644
> index 0000000..5177a67
> --- /dev/null
> +++ b/.b4-config
> @@ -0,0 +1,9 @@
> +#
> +# Common b4 settings that can be used to send patches to virtio-comment.
> +# https://b4.docs.kernel.org/
> +#
> +
> +[b4]
> +    send-series-to = virtio-comment@lists.linux.dev
> +    searchmask = https://lore.kernel.org/virtio-comment/?x=m&t=1&q=%s
> +    linkmask = https://lore.kernel.org/virtio-comment/%s
> -- 
> 2.47.3
> 
> 

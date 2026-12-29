Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559777;
	b=aiWOLS1b1Rgz4zbr7lQQPE0UIVrqxFDcB2eqSzWpCw7LXDN0+GaMK6LtN10Foy60RqjF
	 5J26x0J6ztfklD5Vme5iLMESgEJz8M5Sl1JDoiec6M0hVSl3CQFYQ3a7YewtV8K0lbWKB
	 9Epn1C/vXxQhr/CPj5+Dpe1ucUspimTM+fNLNj8U/EOxZTXyqHhOS6A3vNYHJ9tON/Ej9
	 TdN5Y3YJp7efNmnLBBfP8cCSPp7mDpnID5pZE7QzQUxtdG8LmBX/vuqGX5zOFKFfrI+LC
	 tJFFWIV+X20xXqQNQlsgSkFACwrfGW6d3bhpQUiI8HGg/Se9GRevHsRyxv2pyWdXfGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559777;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=p560obmLpURJ9iAxz++X5FNJTt1QO3hZWeNDiQt3tZw=;
	b=aTRxyZnxuKOD/vufkyKOlqckexgUKOD/PYdHm5Zk6nCkhJ9iUQwrPmd6Sf2J/4KiihV4
	 NK8O1+ZoSN62EePIEgS5B1ZZNnMDhgCgEoNtTdTrpytdTkm4fCSA4A2ic/f/OaPP4cCZj
	 wXWBKCSLzmA4tFBVQW+AzFt7umzJQ8Jxrjsvieo67Y68e124gEPaziOQz71CfLWAwOJzx
	 +9iFXEEPt4tEAS39thCSEY3YNYIJuy5zQRSuIRK7Rnt/lRVY3aqt26rxWG/nzmitF9vUH
	 P7zTgI0S2t434ZI8w04/ctEElbZTNvktTUmWO3BnOarzK+nCRcUFFnWt8IcxhlEv7hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZCKronqy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD2A606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 15:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZCKronqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798559776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p560obmLpURJ9iAxz++X5FNJTt1QO3hZWeNDiQt3tZw=;
	b=ZCKronqyk5Fls5zH49OjEr8lFbKGZv3cn4TXwPQiDHXP7tp3FJWOzT5c63J+1Mvl4F731u
	sS4c6k4+lTkjFoWPKO62dlHzeBvXQeLFA/IpT3eCjd1nxFHuh0wsTVaQSJHee2Qt/q1nNV
	0CZ0UdWfY/DTUoz6IRDOjjIv8lLCyFw=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-470-HqVzdvPaNyuG5IS2IZz4cw-1; Tue, 29 Dec 2026 15:56:13 +0000
X-MC-Unique: HqVzdvPaNyuG5IS2IZz4cw-1
X-Mimecast-MFC-AGG-ID: HqVzdvPaNyuG5IS2IZz4cw_1798559772
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso36796145e9.1
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 07:56:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559772; x=1799164572;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p560obmLpURJ9iAxz++X5FNJTt1QO3hZWeNDiQt3tZw=;
        b=1lW0Gfu9U8PD/YWXjvpuNqMuEKGXond+Wkuz6Ar6SvNMXYLrwA+2d+b0nYzrTxGYOc
         G3aJfleSK7O5LZc6JmJG2QibUz5CUFdrItYr2i24TisSDBvF82yvyOuMg0ERxI4FD+SU
         rP4DyNp5pmQT06wmyc9r+foHaNn719gZrYuuECTvey1wrjtqGJ4mVZl3UBjwvdIMwqEG
         dM1mzjJIJIhn51aMMzHvkmhMiEk0V1wHtwrJFXP/Ftk/QKLEWNZN84A05ucMnPPE5CEm
         9GLkYh5LTxIOcfJlI2AVGpcW1nkWoJLou4p6FmmwwwJan9S1x1RwCjfBOiAtLKvoEFc6
         vs2w==
X-Gm-Message-State: AB4q+uEEdBQi0owFL/KHOl/tYYp3AwJal8DljgRgid5oVZHXnEw41ryP
	/YcTZ5+YfWFZx6MfNiZDTblmhOp0WFuuCyGMk4SvdYn2Yy8gXlqfVNQE7c6C1S9QCuQEnFddSBB
	DUEbuN0s2NkYLFuljYHnw2/L4NFqhO7/JHH+7xJqpriBpkvNmMgIx1z6mh/QlTBC+crlv
X-Gm-Gg: AZFdTZfq08Q1a1FHI8E5uk13/lzoTgo7ryDHU5/UGmIuLekP2acVB36TBXKBo0sn82+
	gkak194Ocrbc5/p7laR9qaEqOXGyjZfnHCoYilqpiQJZ9CzjAij5WxoZQVIiHU5czNgApWlqXxQ
	pM0Z0erRusqOfVzWOG2Id7Jq9ZSg/QYN8UVnIvdhLnFVRxKFiUaxmctaq+GHoYYNzJmcUQgEReN
	6mYTJZcLTpCMSL51kSEqiyGLaElXq+uvVcaYKomPJSfATTNEUucVImM3jcEUJvYxASO59LV+f0M
	6K/SgM9wCT9agVnNA6XBj3m0Q2zVMDbCXTt2v5fegIs1O0op/FjaWAa/LEA5G9+0IjqHlmNLWSH
	SHhGgq61OxBHiAIMp2CL7W5VJ/lPPks2prowJE1w3RLb1LxKY54XH4JM4
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id 5b1f17b1804b1-4bdcf89132emr361097935e9.6.1798559772387;
        Tue, 29 Dec 2026 07:56:12 -0800 (PST)
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id 5b1f17b1804b1-4bdcf89132emr361097485e9.6.1798559771927;
        Tue, 29 Dec 2026 07:56:11 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm612851495e9.2.2026.12.29.07.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:56:11 -0800 (PST)
Date: Tue, 29 Dec 2026 16:56:06 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev
Subject: Re: [PATCH v4 03/12] .gitpublish: update base to current working
 branch
Message-ID: <azPYFtFGqNzVqiRx@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-4-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-4-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: USG1NLnu2XSvdVdyql7SbiwpomHb05t1jqClpRydv0k_1798559772
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:23PM +0000, Alex Bennée wrote:
> Use origin/master for the reference branch as that is more likely to
> be up to date.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v4
>   - stick to origin/master instead of the virtio-1.4 branch
>   - drop r-bs
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  .gitpublish | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/.gitpublish b/.gitpublish
> index d412896..9d42ee8 100644
> --- a/.gitpublish
> +++ b/.gitpublish
> @@ -1,3 +1,3 @@
>  [gitpublishprofile "default"]
> -base = master
> +base = origin/master
>  to = virtio-comment@lists.linux.dev
> -- 
> 2.47.3
> 
> 

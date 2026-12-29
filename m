Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568006;
	b=JMtbBLRUdCytk0MunBX54FBakSP2/AjaKUhhmbZIWbhoHENJh7CTJSc3RknFMXeGNNai
	 wRe4JfPfouuhSLX3BwvBjtwwae+9XW4uympkrunHWMLYhxpviNanbYXabrn04VQXy8aq/
	 GNpZfDUuDAHYremp4UOlQczAEaH0zfiFckH0mzvhCRzl1nMpDZFJ6gHE+qyOVcRIhHre9
	 ND0QTU0gkZGR5Zusrqaw3aovoVHNdNCdiAQe1NnVwVhKgTvXnBwRI9oxHRl7oMWza+rXg
	 MmKH73va57AUfMVitFZQTke1OtuWgC2e843paTQJ+jaHfTZxRo+F2Dg75u9OdEImmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568006;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=NDP/TnALEtHjdr3T4E+wIAI9Bp6ZTBB8yTwPqUEdSbc=;
	b=gSfN8lB42WaWVJQ8KJnpkNzkhYPg9nBbn4/QEfko2u5UbhogVdU9VP6l5HpLDDe4Fwis
	 /5MZNzFs0jhSzymWx7lbRcX4DQXYgx4ZjcycHFiFvlx0Z18rSFwowtU688DWdDruqOhNm
	 qQHuu0slFTeqER/t/I5v8k2H8XY+OwK+CMGGWjRrYOAf2a29P9tTLsAD+Z34c7bzfG8+d
	 cchLuvJRaJ2MwIkRF60swQgAROUyn0xkzbWpNzDkqOUltWX+2rccqZJddy8024xjDGQ0C
	 PZw4/1lRu38DrUzPf+RNznImnHnrp6CMjxbD+gMKnfmf+tSsCaGe4gtJGocer/OF3Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JVNFD0j4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56115606A335
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 18:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56115606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JVNFD0j4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798568005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NDP/TnALEtHjdr3T4E+wIAI9Bp6ZTBB8yTwPqUEdSbc=;
	b=JVNFD0j41SEQjXWH5PLDiDKhQWk6CTHZrSHWmT6jG5dCuv6C33LnCSxvdMkscaKtxamKMa
	eUobqbtJPRWquPcczrFhfLemElwCZF34C1M+YZxKFTk6O05iBoLHZd6OyosVKArDGAXJpS
	5UbbD3qDgPpDeqv1OL6SLV0URqbdAPE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-649-L5nwbHnkMF2S80JJTBOhAQ-1; Tue, 29 Dec 2026 18:13:23 +0000
X-MC-Unique: L5nwbHnkMF2S80JJTBOhAQ-1
X-Mimecast-MFC-AGG-ID: L5nwbHnkMF2S80JJTBOhAQ_1798568003
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso46360895e9.0
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 10:13:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568002; x=1799172802;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NDP/TnALEtHjdr3T4E+wIAI9Bp6ZTBB8yTwPqUEdSbc=;
        b=N1g8wMPRcNqttFt3+YOqT/yBfAN2Nx+CIrLbCgdzSKE9tzmmaVM42msiq9aXRfFOZB
         cc9/vHgPRgpN7OaUNiQGDt6jMOxSIqLnbK22mZh0e6P5HNFprOM6v+adPsVTWeRMYu+P
         6zbbNnbjXrjs4CSshpjjIQFlF3VKgbWxFBJlXSFrkgWUvETrBKrcOdVCvRO4jPn+2lzA
         ZR5HE5QGL7oGI6xA0wvRQFDaCThGfIJZFv2uyTcXtqE1pDORMcdnoI2//kWPWO+FwCDP
         4jTlNdspmdxTyl6nGmT+Xl+rUMwvp/xaZKFYPDBL8WLqjzwPlhxWPsjahk7YyzcRUbxw
         Rpsw==
X-Gm-Message-State: AB4q+uH7zWGFVEPY4+e6QUECmuJCPpH8CIFrTRV/UbzljLAAt8M7xtb1
	ssZ23MV7Kou9xpcYNufKhnoOxdtVeGOhpbg6eJJNBCKQn9hMnEvlLmP4ISaPEdLekhCul6rd7NU
	MA6lIlDgxkU3fzYBPZOpKPD27Am7b5lniTkAimpa3Ql1yzvAdsRDSjNoMxaK3TRcUwlPS
X-Gm-Gg: AZFdTZdTWER0VBxCu/l9zCPdJxlBeRtuKwojOKh1Zd9a31vv/0awcqhbj38wS3Y1RWN
	DbzjFZYGInDnlGac4aRCbjcHlaZes8prrKa616ZV4aGKX4vz9+XYJCIftPZ07hNwSjrsMfhbJlB
	9F4vUdOiGkeQ5F3MDGg9zUq92LoXJx0t/i41+mNwvoWlM/WBXX22HwY6cnXalL1gApjzvfpLwyR
	Ogn4I4LXc4wpJPLiwA3rfA5MPDcQWNy+EB2WVY+4HK/+Y+HBBGYW0pz8NVwWKeE9czCqtyhhL4K
	/TCdtd2CCMmOwXori6qaV78lBLbanA9IfOlhmTBNnMXOcbtmhAKck/HbawJPfOpvXdAOlMtOAPF
	VrUFjxE1uHQeo+qLPyWDrxjNuQPfv4BHJJ1upY7/u/QTT6VWik/RSqAi1
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr360561025e9.4.1798568002677;
        Tue, 29 Dec 2026 10:13:22 -0800 (PST)
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr360560675e9.4.1798568002317;
        Tue, 29 Dec 2026 10:13:22 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm458001655e9.4.2026.12.29.10.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:13:21 -0800 (PST)
Date: Tue, 29 Dec 2026 19:13:16 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev, Parav Pandit <parav@nvidia.com>
Subject: Re: [PATCH v4 11/12] Makefile: add some simple make automations
Message-ID: <azP4PB2OgiWIxtkw@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-12-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-12-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: IavA7nurS8_wxgQJ7j9M23UOeTVSJ228ad8FCMcQUZE_1798568003
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:31PM +0000, Alex Bennée wrote:
> This is just a helpful shortcut, especially when editing the documents
> within an IDE which will offer up make targets to build the documents.
> 
> Reviewed-by: Parav Pandit <parav@nvidia.com>
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v3
>   - rename local to draft to make intent clear
>   - update help text
> ---
>  Makefile | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
>  create mode 100644 Makefile
> 
> diff --git a/Makefile b/Makefile
> new file mode 100644
> index 0000000..f08f13c
> --- /dev/null
> +++ b/Makefile
> @@ -0,0 +1,34 @@
> +# -*- Mode: makefile -*-
> +#
> +# Basic Makefile to aid automation of document building
> +#
> +
> +.PHONY: all draft
> +all:
> +	./makeall.sh
> +
> +draft:
> +	./makeall.sh draft
> +
> +.PHONY: html draft-html
> +html:
> +	./makehtml.sh
> +
> +draft-html:
> +	./makehtml.sh draft
> +
> +.PHONY: clean
> +clean:
> +	git clean -fd

Will this command eliminate also ignored files? I think the intermediate files
are already ignored so this command may not remove them. Also, bear in mind that
this command removes untracked files. 

> +
> +.PHONY: help
> +help:
> +	@echo "Build the VIRTIO specification documents."
> +	@echo ""
> +	@echo "Possible operations are:"
> +	@echo
> +	@echo " $(MAKE)            Build everything"
> +	@echo " $(MAKE) draft      Build unofficial draft"
> +	@echo " $(MAKE) html       Build just html"
> +	@echo " $(MAKE) draft-html Build just draft html"
> +	@echo " $(MAKE) clean      Remove all intermediate files"
> -- 
> 2.47.3
> 
> 
Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

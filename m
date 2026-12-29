Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570688;
	b=u2KpqCOxquGek3eMTkWSDV5oa16379Phtut0PsDpeo4ePms3LNXydXV71KveXzOIgaHY
	 awgJt1GxlFkoeo5rCgsmjj/xhUbz4zWUJFUYY5bElE8qXeA5qx6VkMJG+5aOG3T2ugnui
	 bOZhRdSaoQct8XztRTqEz9irCKB5+gx+D7SZwP+SdSArguc6DN66JeTU4IjIV31Z5sVVp
	 QkO3Gz8ZcuF4tDkj+xB2/xQLBj8oV8bnn9U5RnWvmjAQJyKnm2BGBpmytBZ/ntVT25jlh
	 uBHRUxz5PBc8i4yuwoTFNYY9jTh44RIlkN1pmwjcnlJhotPe2cUGINE9FOGnyNohujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570688;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=+NqnBDMD/voXamEPZ7GPQa638sGTj+aVo2b7STmqvs0=;
	b=c1k2dgql7asbqzyp14M8I3Sp6ZbomhQ9Rw/1vK3gY6+ZywipUCGvZOU3xtuw6BRLsXHC
	 OiNVdlXhFAzJSXO6u62L5Cvj6sRKxzsGpDGpmoU4LkbvRso1V53XKoBpP0uel9t6paSuo
	 8DShaQFZAE2BqpLanpEqe6ED+OqjViGBkzHlY6u/HtRdzgBOTJllAclYKguorgogdurQK
	 Ann8PlA5MxS34Py4ULxRlOiXIhC96W1lv41cxVbzvWUudRB/5i5SeKS/yjDKwAzvuGcRa
	 /JDL8lHviKNPz8qg13jvIGAraj2dHo25H3TCWirZUbWoJYjhPmoqWneHvICBU5x7I8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U6o6do41;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E61A606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 18:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E61A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U6o6do41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798570686;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+NqnBDMD/voXamEPZ7GPQa638sGTj+aVo2b7STmqvs0=;
	b=U6o6do41w0yHWykzNMWeZqs5u/1OkCKXGc3xCPIaA4MhttY7E+U66uMdoRuS3PLbjKb+gE
	t8jFkXOOorzXkHJLfF6woqML/95sJXn++4qCMpKTsAQMqnvY8DudZy0G7/drG2cyoonSpv
	GTwX64KWtt7KR4SUIgs8oL3cqrMxTbY=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-348-H6l_bGFAMZiuRcmX4QO11w-1; Tue, 29 Dec 2026 18:58:03 +0000
X-MC-Unique: H6l_bGFAMZiuRcmX4QO11w-1
X-Mimecast-MFC-AGG-ID: H6l_bGFAMZiuRcmX4QO11w_1798570683
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9541f7a9888so864733985a.1
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 10:58:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570683; x=1799175483;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+NqnBDMD/voXamEPZ7GPQa638sGTj+aVo2b7STmqvs0=;
        b=zkLo28vNmXPteoRlcHX0s8ZAh1EGfoJ5+lsfqWI+F7D+YpuNwOgimdfZeaHAlcSUBS
         5hLlPKUs2lJqWkNgZIsetBS8nVS472GSU5tDcZ16r68d6JhAUBKFkqRo+oy3WLecca0d
         90pvQCup7Nkh8K3Gu9bspuKxzIPgTDANWZjZGtbbEjC1uNjsXXclfIdYb4N+lY4rKsza
         LeVIZ+wG1MAt/EMbtZ9MnkpOr0ZWIXR42VIz1kSJIxRyw3uMsnqYC+ucmrAQ2vddsmZl
         /BQVbRXy0S9ISl9Q2s1pDkbfnZSHqRMlTECSlm4TaUO9ePegiqs1p0JZIHkpSwIyv6xS
         0Ixw==
X-Gm-Message-State: AB4q+uFLxYeZxJJhDpYCMbGHkRT+Achx/zKu1qrxjVrROfRWz6WGiHhy
	IllMljwTIpJ2GL7Qjl8L990TMmHexJI+WNoXMiwyLR/4IG0U5V2xsvrOFL5TtGHdaJ6Ep8BP4qn
	Ke6g72ROsthQV0eXdbNsgMDmeUdLQkyLkAc4eJHlYZGTxvLZbugYDLvnJ40j4FwXxhdAF
X-Gm-Gg: AZFdTZe0SloLABeAXQYAvyJfOYVLflr/Hd92buxEFuOBizaO8U+CIkO2AdrUQxhkmAw
	0lcWVygsXPaNDtB0nIRBY63q250NSYK72WC4YIB83T3naFl5VqhSNGO6zT7dKvcAO+T40mgWDa4
	+bDd/TX+SJyeG2PfPJ8JzCEDktnXRKxf9ndulapFvAwH5IASWyY2DAAQJ1PAgRJ7EzgWZA4Qgnm
	iaSTavIc6Am/AQnUajUJXdpfJ4rmCrake2bzoWL87MBX+QdhNG0BPHqgNeC5ntVzBuQ5SzDNxn9
	PdfD5NCtl0vJFtXKwbtLLr6EPGgfNrvH/NgbjMPuhm0J4gaRTEEeK55GB3TXZcHYR79halZBlQr
	64Tk7Xb99I1URSxGC7zwotT3X8O9D/mRyD8WMLZA5uLMwzBCu6TDpSBzK9MY3gil5BMogXCb2Ui
	CyYghiiN0zh3N0uZOG8XRZVTeTKRg=
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr2216374085a.69.1798570682772;
        Tue, 29 Dec 2026 10:58:02 -0800 (PST)
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr2216369485a.69.1798570682187;
        Tue, 29 Dec 2026 10:58:02 -0800 (PST)
Received: from redhat.com (pinamar-201-219-67-47.users.telpin.com.ar. [201.219.67.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm2387011385a.24.2026.12.29.10.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:58:01 -0800 (PST)
Date: Tue, 29 Dec 2026 19:57:57 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev
Subject: Re: [PATCH v4 12/12] .github: add a runner to build the latest draft
Message-ID: <azQCtYYwiCJoAVmi@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-13-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-13-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QGmxRUiVWklD4rS0b48Jt4xElZzGMsEkPGDKOVUkLbs_1798570683
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:32PM +0000, Alex Bennée wrote:
> This will run each time anything is pushed to the repository and store
> the result in the release assets area of github. To see an example of
> from this working branch see:
> 
>   https://github.com/stsquad/virtio-spec/releases
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v3
>   - amend runner to use "make draft"
>   - point at my repo examples
>   - update to latest texlive action v3
> v4
>   - fix test workflow to also use v3
>   - call make draft-html
>   - use different asset uploader action
>   - include ms core fonts
>   - fetch-depth 0 to include tags in checkout
>   - include zip and pdf, use glob matching
> v5
>   - configure safe.directory for container git calls
>   - add contents: write permission for releases
>   - bump action-gh-release to v3 for Node 24 support
>   - update test workflow to build full draft and upload artifacts on PRs
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 

>  .github/workflows/deploy.yaml | 36 +++++++++++++++++++++++++++++++++++
>  .github/workflows/test.yml    | 31 ++++++++++++++++++++++++++++++
>  2 files changed, 67 insertions(+)
>  create mode 100644 .github/workflows/deploy.yaml
>  create mode 100644 .github/workflows/test.yml
> 
> diff --git a/.github/workflows/deploy.yaml b/.github/workflows/deploy.yaml
> new file mode 100644
> index 0000000..1fe5833
> --- /dev/null
> +++ b/.github/workflows/deploy.yaml
> @@ -0,0 +1,36 @@
> +name: Deploy current state
> +
> +on: [push]
> +
> +jobs:
> +  build:
> +    runs-on: ubuntu-latest
> +    permissions:
> +      contents: write
> +    steps:
> +      - uses: actions/checkout@v5
> +        with:
> +          fetch-depth: 0
> +      - uses: xu-cheng/texlive-action@v3
> +        with:
> +          scheme: full
> +          run: |
> +            apk add make msttcorefonts-installer file fontconfig font-liberation zip git
> +            git config --global --add safe.directory '*'
> +            update-ms-fonts
> +            fc-cache -f
> +            make draft
> +            echo ${{ github.sha }} > Release.txt
> +
> +      - name: Create Draft Release and Upload Asset
> +        uses: softprops/action-gh-release@v3
> +        env:
> +          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
> +        with:
> +          tag_name: ${{github.ref_name}}-${{ github.repository_owner }}-draft-v${{ github.run_number }}
> +          name: Draft ${{ github.run_number }}
> +          prerelease: true
> +          files: |
> +            Release.txt
> +            *.pdf
> +            *.zip
> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> new file mode 100644
> index 0000000..d8ee25d
> --- /dev/null
> +++ b/.github/workflows/test.yml
> @@ -0,0 +1,31 @@
> +name: CI
> +
> +on: [pull_request]
> +
> +jobs:
> +  build:
> +    runs-on: ubuntu-latest
> +    steps:
> +      - uses: actions/checkout@v5
> +        with:
> +          fetch-depth: 0
> +      - uses: xu-cheng/texlive-action@v3
> +        with:
> +          scheme: full
> +          run: |
> +            apk add make msttcorefonts-installer file fontconfig font-liberation zip git
> +            git config --global --add safe.directory '*'
> +            update-ms-fonts
> +            fc-cache -f
> +            make draft
> +            echo ${{ github.sha }} > Release.txt
> +
> +      - name: Upload Draft Artifacts
> +        uses: actions/upload-artifact@v7
> +        with:
> +          name: virtio-draft-pr-${{ github.event.pull_request.number || github.sha }}
> +          path: |
> +            Release.txt
> +            *.pdf
> +            *.zip
> +

Remove line

> -- 
> 2.47.3
> 
> 

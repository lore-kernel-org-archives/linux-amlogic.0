Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53908606A335
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 12:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VKVAG7ak;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGL1h+8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bY/17iicN1QhdJjb7qrtN9ICF7CtKvq3tNuHYTRHnkc=; b=VKVAG7akOgxbcS6vIiYWXmiqgT
	yeET4xiIdmeoqBT0ZXe+pbYStbuTsGL6aYipSwx0yo/DbuHB1wuJzic2F1kHTDg35XzzhKXu+vwqX
	kNvRnYZ8Igos3yVmuiqa0rr9Fw3QuYwjgU150a7HQrP8pYbJO/nZ/6q+F3y0hYsSWlQafcUrvg6jh
	WTko6AEI+u71IVZ+tUOLcjdPWDAeuBZEm6R+5Iv4Vyt0DScsSpvxeoAj+wAj2O3xk+GNbPRsZfc6H
	hR0Zvuw/Kr22MYaOJtNT+FdoQeLtGV3paGa775e2uLuuHKoBTEPL3/H8vMf1p7uYdnF9NJZgIN72S
	6gTMdGxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisdM-00000005bBH-3vxF;
	Wed, 30 Dec 2026 12:18:24 +0000
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiscs-00000005asF-370v
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 12:17:57 +0000
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-925c0b6adfdso8572916d6.3
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 04:17:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798633073; cv=none;
        d=google.com; s=arc-20260327;
        b=ksGMi8g9Llhy0NHpJpaHykv2bozFv6tRIyzggSPETc1bk2M3M/rVi1F2yWdPGl386W
         Tip5nDv4eLM1PxPAzDQQeN6QtGpVlglwKsDjVrluBCZPwrdfabfRC5NvzdOAMT2EEBZt
         TR7YuXHxDhGAXeciz85FvQt3HjXhKBsQ1EyLzaAnEycqHHLuJn4RQ2nVhM3+1Vc55vt5
         p2DeeVT+GeC8+VoBseZMplgGxQWmcPiuyZYLRqMHplQ88AgxYWFm8MvN1yo8brBgW1w2
         7aLYFMaX40wGAdjyfqSCdmnGX99YddDzXQ98PO1w+Jry9k8+1UK1mJx8ra6qIhHs8M0c
         T/Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
        fh=ns0BgKpngwXaWZpTUztiBsx86xDjISVl3NbFRO0O8uQ=;
        b=RXEAsShu8UTPba3JToojf3A9jlrGGqDWCQz0bh4w7RhoAM8mKV0dNmBPNRI3xmjf/3
         wDQ7Lmt4FqBsn8+Is6bFrVgeFQf7vE7N/iUz4WoG8NkzMcbnvZM0qtK+0o3eyiGrZoPG
         aPW/tan6kYK4EDCxGqWNzwkX3cUciD97UGv5e+UDpV67wBaAQRp3qm4tte4srzBw3l6k
         6QG22JZARqxW3JgarvBHrIM3VLwTVKxwrUFD13AsRrsUvvmOEq1e0RTSTuDcsJ7ElD0J
         Y9iQTkad544+4IPHEtj/k6zCp98ZD0i9hq5f1sLMySRcten5zo7I7pD16DMq1L0IRLpE
         /hBg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633073; x=1799237873; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
        b=qGL1h+8kxJSvxErTGIPSik/wHMxta+vtYasyBTuC8ws1n1BklPbehoBn3P8bV8XxxR
         6gankZmd6K4JCzotMTvU+5yyidvxTBzqz+8noo8E0PqtxAnH6q79KxtgdXNT59Y85aOx
         6A1/GjNA4kJbQgGkwsC0dCkNJRf0LIAC2bdDsiG5v9Ux8B8nrBI+W16S66B7/y7iRYPh
         IADM02uV+17TbeEZqzpjbujox1MP/rG7uiJpLSEB3GQbaLI/xOpiZroY4MZTZeyN7aQ2
         oOykABb3vhT/djpThgwMjGrWO0+mXZjlSThNZq9l4I+IE9xOQNJkV5z7z/WHZVUZQG6B
         CS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633073; x=1799237873;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
        b=tuvlbaIXx6I42lSsUj2FwzCUUQUeylih5EV4tRga4AC6GUp37wkJevAEYFKorwSn3Y
         JP3pch3uax8bnbWOpjpV6OoD/Gbl7yG9reiWgreb9b7LW5S3s1psaAL85sNNIGRqgpdQ
         KnSrPgTwd2FC+P+uIXFHOQwXsrqYtFYWsB2Fkpk4z3pMP2uoCPerTQg7joLNDYouwvnd
         0byupGM52u/T0pYWK1Ku5ykOfE3Z1vRZJb+OKktvXmn/D1Ucp+s0k6vlL4gHzDyD77EY
         G2HTiHVZF2e/ycL5nYJJ2jW+LTu9FDXEnKaJfmGRd99ZBf/c/3Tp6gJyz644Jc+3KqL6
         MI/Q==
X-Forwarded-Encrypted: i=1; AL+hErF1TEoyDE2r3TWk2o/fl/vrK/PAcKHioSmF66gOspOBfZdd/5oOw9d/fvPtu0kgd+7X3qqGef9Wkxn5eqPB@lists.infradead.org
X-Gm-Message-State: AB4q+uEAX2xmAzIUEidEYI5B6u0B8rlxfBQNsXL4CY5sQ02h11ySOlb3
	u2iMik8yxHmqeYyeIw8l63F6geUyfv0uyO1mSoXNERifMMbrc7m3nhWWF4lvtwvQDVv4iPgffiH
	P2osQsQw1D1MLdzlhjGUJHOzj+B0yTX0=
X-Gm-Gg: AZFdTZd9tVjcz6GUmhT2otynK1TGvK9dq5bi267MOL//6FUlp0FaZSpdA/NrwI8fNul
	fbJghvbkVAH2A4Zws+43bkKWjyBeJcQDcPyGbooG4oOh+ZGLTFyQKsEV5D4lVdPubhVbqDqqX4o
	CtAj0jhzvrVD10LCsYYxNQyMDi5EAzHbRclccsriDv++zIOFXMfbvZOl7JzeVR+gUDa2uZ76o18
	6kc6TzwpBqsM9xfwV5iDRiegqF0Jd4WgRG4qXzun7vzCXBIteovToxjy2bIqW6c2DsjtwMaj4fy
	ojMqSWUEr8Ioazm0E5vZsl8xJiW8++H+Ubi+15FhaJO0dpm3xvloCeefoAx9zZg8q4YdUTsCOhm
	0GF7oo5eDnTTeagB5tHPXA5seCpDTULDjFHpjQaDi7HG6HXK0bT3YKEWrmg==
X-Received: by 2002:ad4:5f8b:0:b0:924:9ac7:6f6e with SMTP id
 6a1803df08f44-9249fb70007mr633034806d6.1.1798633073104; Wed, 30 Dec 2026
 04:17:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mayank Raut <msingh2127@gmail.com>
Date: Wed, 30 Dec 2026 17:47:42 +0530
X-Gm-Features: Aa3M54rSjHmTWCrbwwqHaSAIfOH92yaMeSI3Pyfns1hxprpSanLzgmbr0Q4eaD8
Message-ID: <CAEsGsFnBRxub2e-dW-eBx_g1uCoc6FwGkbzRxN+O39Jk47V7JQ@mail.gmail.com>
Subject: WAVE420L (Amlogic S905X4) support in mainline: wave5 or separate driver?
To: Nas Chung <nas.chung@chipsnmedia.com>, Jackson Lee <jackson.lee@chipsnmedia.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
	linux-amlogic@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_041754_814767_9B07E0CD 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nas, hi Jackson,

I am working on mainline Linux support for a set-top box based on
the Amlogic S905X4 (SC2). Its HEVC encoder is a Chips&Media WAVE420L
(register block at 0xfe310000). In the vendor BSP the kernel part is
only a thin memory/IRQ/clock shim; the firmware upload and the whole
command flow live in a userspace library.

Before starting any work, I would like to ask:

1. Is WAVE420L (WAVE4 generation) close enough to the WAVE5 host
   interface that it could become a variant in the wave5 driver, or
   would it need a separate driver?
2. Is there public documentation, or reference host code under a
   GPL-compatible licence, for the WAVE4 host interface?
3. Is WAVE420L firmware available for redistribution in
   linux-firmware, as the wave521c firmware is? Or is that only
   possible through the SoC vendor (Amlogic)? I have asked Amlogic
   separately.

If WAVE420L is not something you can support upstream, that is
useful to know too.

Thanks,
Mayank Raut

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

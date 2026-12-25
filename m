Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552AE606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 25 Dec 2026 11:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lTMDkrS0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou5lv1k2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=awbP3eWiVKhS5f04WdEfhnugDObsG9DePJab8hsUzO4=; b=lTMDkrS0801aNu0i+iL4ljCC/j
	byqRlwHZqfVdXvKbtJzesBO6uqiZK3Dgnk7IZSdJMuiMvTPKZprKXnfWuaRSFJDhgiIrPuGbGzQBz
	JDsM0er8tvLburakKJIGTOErlYtHKgQsNFwq/xApk/PU1N8pr0XIajJY7TM8iWmvPHkjVfG6YXN6a
	bDeXvEhFbB4SGrT5KNLmEO7zoXzWu3V/PzdmihOc4pc2l4QDhqtBUmuZXhC/JjpsSbSsTg2BXLXmT
	DUgSoXItOoyulXQr6kXF/qEMidbJ8H2g7X7wyaKaeavLbXTOh/ICGpnsESnq/yl41kpwws8+dB2ZG
	l/0+/BRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3j3-0000000GJtb-0mHz;
	Fri, 25 Dec 2026 11:44:45 +0000
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3j0-0000000GJsg-1ajU
	for linux-amlogic@lists.infradead.org;
	Fri, 25 Dec 2026 11:44:43 +0000
Received: by mail-qk1-x735.google.com with SMTP id af79cd13be357-954a626bf04so56885285a.3
        for <linux-amlogic@lists.infradead.org>; Fri, 25 Dec 2026 03:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798199080; cv=none;
        d=google.com; s=arc-20260327;
        b=rwEomkh1iKnZMAoq9temo2J0gmBIUHnKxDvZ58yJbSJstnSFies5jGZvvAE/5wNjJj
         SiMTDNb9Df7GN1Bf2xNLxumpByDY9RmtsczNUncVkGnfO1todaPeuVKKO1xmLDfayYrn
         c7mQUsrDJFo4VnTYqegIJfmvZq97zfpEWSjhBGHwVVAw/yyoTIT81/ocleP/WwE7do62
         jEVxjW+vfjirFAlKkTYtRkGbekB7JrGmE4xvtWdKfEE/S6refpzs4joPcuGm/GOk/p6V
         ZNEpI/l+8N+2t2bqHVPzmWn8d0i4Nd0pIuuihmHcz4kCWBxglL4xxg3/vZFbKQeVb9TG
         +BZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        fh=nVu71Y59gCeEDACVOzwHAmRog7r2tXt530uD09DFr0k=;
        b=DXEsEvFghdT83AUKyXCnfV2iZmJDaAxghfpqfI4aeCDtc+3MSEaHXcTu78l8bhwGvS
         LnYTtTJewEqarMl7N96Frn0HlGeNqAeGI6jOIpRV4ERU9UyHxMfrFn1CAepX4k72awZk
         i5xQcesCPymixnB4oI4fOY6/UoAyVTvrF/VsdnRW5mCF4LBy6JbaHSiY0h+wL7icqPLM
         b43Q2Ny095iarfk9XRcm4MXzJPbaj1BDmNQAon2dFe9CIkMZsEqGWVhNdtw6OA+bM226
         Ahciz80DPjmbif3Kwnc2L5XhYNUW9573D0Uwb97YnVC4rT4E1B5jH7JDGCORCr61Qhm3
         7swg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199080; x=1798803880; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=Ou5lv1k2UHpX7jZfnOkJFED2drU4f1UIifpST2pcUTvbawahDN/XVmqVVYs9B3TeJl
         1A/DcJYGQtakNJjhlZKivaZ5qnxb0kv8uUc9/Dj14LY+OM/UgqoW7RZqrUnEZOIc792c
         5BOKOWxuPLil1Fbn9U77OCEhLtc0t+/7MRyZHAVesDxeU9XUPv4iDZfi1Ds0SHxyDGPK
         /Wt7jfuKePv2zVOKXoZ8YfKTLBIxoxcyD0e4pQLkf/irOhsdkZGlsKOW8qLP+WICcRdq
         fcVa2GKTpLfI+ZWVeDSdG2q8xIhdN7Uv+xfB+rMOYE41x+tHx55wEavw3qMEAXV5gw6e
         pOBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199080; x=1798803880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=sU5M28PkO2nBEYh262PouiHDTizbCL/4nq4cqUzazc9vuhtKrmRuSgoK/JOws8Cq8t
         yqcrfHAdJ8AKrcQdLQxzZtRm1VeXVu4MPwdKhurVTNyNDoZGq0VbUAsZhGpa7fLDbAAN
         edoBiSrt+yRBPIyfl7sjGSzCJDJKttlCG1Cp+FzYiplYBYfQdxrK6ZjDRGIfbrg12nqy
         ELtmWRneIUwjnTubf4WTR+wIhFFAtc3q/t1uMvi2Du39cdb0qszVeOH46zU1AsBV5pe9
         gO9IXJtotOAyea/6VNpdB0a1QfF8uANLgMDs7NZvdZn7MeMFcVc49W2zDGzzed3QJMO8
         f0qg==
X-Forwarded-Encrypted: i=1; AL+hErHrJZitwPphIH1ZquFXbbcJ0mKvfhBZMb3NxynaTJnmMx2vhXPosZdDnEeRLZ2YGG51KTCQDKDETC6HOJPK@lists.infradead.org
X-Gm-Message-State: AB4q+uFye2pMQxRvgPpVHEoedt7j1U8Mo+bmFg0wryOdMO6WpPjGehV5
	7FXYnz/92VgoR2QrzEgytw5UA4LgHlROOG9cMwWkUXQBkp/m4Iy6x2kjA6cFvtdOXwsvQyxEy/6
	0yA+2xcDLLT3XypO2BV+ReA8swY9hNH0=
X-Gm-Gg: AZFdTZetZg4aKGPfwXCCXouT/fIMok741XbXKO/cuaYWjy7SYWwxCqsIRNmYhnkBHsG
	LhxOBTWcmJHka58sYQ3PdWw6muwE49n8iLg/exmgIZd/WbThe2KtofP1ia1uQFMrVTdBrR6nowh
	pWdtDK7slBmUj6cUg0MdTdQfrgoKBMsmFxH03qNIrjF2clZz17NJBxUCLkjsAo2GB0/hfqiU/AR
	qHcXQNfFhZqCuwYohj7lhOkuwFC8zh7XUB60IhVGkJ2/IxFofF1TsuRNUoMgt82PwDP8tL8Pdhi
	XukGk+u21fvYjM7/Gss2FmsnxOOzxGU/mFChbaz/4ebMJ3Z/RGFEgPQ46RMJXRkp64ekPcfqaNN
	3KKCs9nIkINfdlzTSQu48DcIltRUehqNL4uFd/7bTkOla4onN400RC9rD5w==
X-Received: by 2002:a05:6214:c89:b0:924:9436:54c2 with SMTP id
 6a1803df08f44-9249fcb1361mr284185596d6.4.1798199080612; Fri, 25 Dec 2026
 03:44:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com> <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
 <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com> <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
In-Reply-To: <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 25 Dec 2026 17:14:30 +0530
X-Gm-Features: Aa3M54rL_fV2zXcvSHLxbevE2UxNM-GfBw6TYtcv5jbtWUtAXa4buq811ECYwds
Message-ID: <CAEsGsFkyTuq8BYta2UGiQ4wYDUE9YiMcbvAHp1xBsu3OyAaPew@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_034442_439360_486D4C98 
X-CRM114-Status: GOOD (  11.75  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026, Xianwei Zhao wrote:
> This brings us back to the inconsistency: GPIO_A14 would use an offset
> of 14 for pinconf, but an offset of 0 when used as a GPIO. That's quite
> confusing.
>
> Therefore, I would not recommend making this change. Keeping the offset
> starting from 0 would result in minimal code changes, and we could
> simply add a brief explanation in the DTS comments. What do you think?

Hi Xianwei,

Thanks for looking into it. I agree, offsets from 0 keep pinmux and GPIO
specifiers consistent, so I'll describe bank A as a 2-pin bank with the
datasheet names in a comment.

The registers still need a shift that the DTS cannot express: pins 0
and 1 of bank A are bits 14 and 15 of the bank A GPIO registers (bits
28-31 of the drive strength register) and bits 31:24 of PIN_MUX_E. So v3
would add SC2 match data with a multi_mux entry for the mux offset (24),
like S7, plus a per-bank GPIO bit offset (14 for bank A) applied in
init_bank_register_bit(). That is about 45 lines in
pinctrl-amlogic-a4.c, and nothing changes for the existing SoCs. I'll
test it on the board before sending v3.

Mayank

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

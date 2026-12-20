Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC0A606A31A
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 21:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D9Ckixk4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Uqj1/WRh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rzI2povznMP0ggII/4FbU7uaNOtFHlU8ObSz5BIZ9Fg=; b=D9Ckixk4UA5SelfN0b4Y0jiqKD
	ytCKKX5R2j0LJOPPoiiKaU7QxoRE6cHtzbRsIRFr9p9/syZ5gvxHTBRPqbRg8fQb7qhWmc2HseVDv
	tCljdtNu++Ki2oEjd6LGd4zmhmbGgza3+rMtVw6YpuXvvWADPTYGT2lkQYGZiCyoD6fDwFX03/FjY
	6cQSMu7e3rdgRgLB8/f3IavFZGJyFcWvMbbo45N2jRTo0mzjd/0+jmH/NY04iBKRF1SIPTyShAgZt
	EP42SLENXn61akUJPVnDTZfT1IzaX75+qZ8gOPZfUywxGKTzHe+JV7DjmGHj19mJ5jFnvXgeNzlEF
	kauBs+Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEh-00000006nbo-3HFd;
	Sun, 20 Dec 2026 21:14:31 +0000
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEe-00000006nb4-30Au
	for linux-amlogic@lists.infradead.org;
	Sun, 20 Dec 2026 21:14:30 +0000
Received: by mail-yx1-xb12f.google.com with SMTP id 956f58d0204a3-681f81f3580so173384d50.1
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 13:14:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801267; cv=none;
        d=google.com; s=arc-20260327;
        b=OSlSJ6YDy3T5FLaBrtaVfXUlpwAtdoksBSrRvl/6uXUTKuBCHXdE8ZPEmC8WMb4auc
         oWxuwGhM7bkMP4B8OmpAt/kWF/xN0zwn2/cqp9uVVI+gxtvB+PwiXeF6nUyCJqeN2LwQ
         EDp8Cqxt4LEfxsOmhGsNUhxE469WTUEdUhWtRFzOpuFR3JJ3WbHduApK810joM2aB458
         rZ0DpNhQh+mHm3EtfJ4sKeotzVyn+dKcpYCm3buui3MvytqHGDiSa+f1VaaPDLNoFGX8
         kHw/FRdpCqUYkUgFce4BqRMttP3dzwLP4vROl7mbX1YkWCwqk3rYIZ5Or0flPS5oJiZL
         S60g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        fh=4qVJ31HdclBzMbtZHHSyDaTF1Afeq/rQIDozzUb1knM=;
        b=rWlbuevnEQ1HTsYdXJ5kJ2Lysdr/N5LbfLhvIzKl7HYg+2LEWdN18ObC7qvb6CBEKd
         HJwLYTqv0ahCwbZLORyBZpncijsjwJHYoqcBHdbumFkcPJHqCtn+8d4nIjhxL0fxPaJx
         l2fcJZt8T84c3yyWBcnCcXVe1SWzC/3UBVrvyaXmXsntJsefBrkwcZQ9FYuFMJJWlwIv
         OxCGQMOdcWTsikk4brfVnDuzrIbKICitmr9ONMRGtN19T67hNi/fekwZ2zsM+YBGJC4X
         mdvN2EdR4bX04FzAlysytDWZrpdBy/sk9dZPm1FZZqarm3McMLO/BU+gh3Wo0SJXmBbK
         gtXw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801267; x=1798406067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=Uqj1/WRhP/mtrsKwsLELeJvn92Dqmf5rGktAH9Te0hVQ3FeNUn0+vDnKbHSY5q02rB
         ee0OECGeKvK961frN5DuXSb9zvgUN6MLTJfs+Lfqo/DB3/iqNFPyP9RJZgMzkc5oYm7c
         1HdMUfGpFyk4UGXgJZJ9iewi98lKxe4LiW0QwBjNPvlBGRW2dnZW5zsw2RbYTJX2tG5/
         8/sPTRk3WgTOE3JEOv1XeOzBqRKArt+iLMBpoIGnZdHvodUxqT94x3ryAAUs04inEIqO
         Xh1CudZQHsVthXvY75Z5wWl2zAoYCRp6a6RDIAuuKZXQMelBd6w2dWiZyeJZ1/ydryKF
         T1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801267; x=1798406067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=SzNQqRd5qobmd3W4FKzhcCea7C8w8vvSycgy0Bh6yLqSCRN1vtmlYyT7ao+0tw8Als
         BS2O0JbBrpnXsozrr5c4KIa4uGdsHUBdzhvC6UUcICD7XVDDxu8K2NHp8HuQvQ9hAnRO
         cpoNuTPi0cfO/sLh3Aezl/fF2VxstPJKMp/VIjSHWhDh+KtvMVpybIGKM/nE7VX6qCf5
         7jQwyn6QYhh62SyctJ8ftsetHYUPoa4V8GnyPYRWbjSf5MG0+iNTvIkEf9TOEwX/twer
         j+doFADAL9Fr+atJ8DOgZmMeLsXZwoqe64snKOCIinBnRJk6votohK5k2YanZe2FaQDH
         LsOw==
X-Forwarded-Encrypted: i=1; AL+hErF5W78lNT93R14nfhBQKhfjyu6uaSAO5nOkD1uIqSBCzwlE6NqXSTCTgy1oYnlrj86buXNhD1bgusUCp9j6@lists.infradead.org
X-Gm-Message-State: AB4q+uFUSZfAtoJSf9ohqG1PkE/pWSM/GPU2dXqNjVrdC5OSfX5XuPZC
	2k0XW5+lCwkMUZCBwqiSzbGVLNiCpECpUFSbthg8Xic/S4IjWaUpqUvjmFIYK8z3vc+T87jAqoL
	taTnMKjr4RqViKB0D6Kbi9jg/rlSD22M=
X-Gm-Gg: AZFdTZcsXICauqYfch8E3JgzPAguT6bRwgiM6LhNkBu/DOGyPjV1eOgneqMBHgBf/zJ
	jHH7DXLkgV00JkcPrziuDlL7rK1BA+fZbb6FT4ywxVJ94nzn8Hf4lV6GBOFrGPPcxLW7upsKjUW
	qBJRwOw9bLwRfZZ8OF5OMAyIjfwYVXnsc/7Ec4IKkPgMqGEbzTOEicxaOj1SnYJl9Viz92P3F8J
	bh7TFxpDCXsN1iwmeSYlnmEiaV3qp3Q+YNporG1XIEBh71xctHXn68lPk5YXGxbxMNUBM1J6RbU
	+bAoSqXPXQpDNLInV3z58kvxPjo1pA+i7FRAbL8lnXIq7OWyTZ9Rj9GbfvFQTUYg0oIN877atAc
	6LwbJMY+kRoqyOKTszULIsr9Gb4Q+BXk0/YnM11p2JmQIjEH874CLRftjP0Q5EoFGHs11Q1mukm
	lBLVRNA413JPAkuet7
X-Received: by 2002:a05:690e:4147:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-681d9de2f46mr1711813d50.34.1797801266960; Sun, 20 Dec 2026
 13:14:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:15 +0100
X-Gm-Features: Aa3M54ov8HdYAtk0FF8BMFKJ1G2VXrgjJh0gD_o34VhAieWUYGfe4n8drwJMKF4
Message-ID: <CAFBinCC7m60KusaOe4=zzEu5=eOxToc2UqP26ERw4U7Bz--Uwg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_131428_770178_4137E3F4 
X-CRM114-Status: UNSURE (   7.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMTE6NTPigK9BTSBWYWxlcmlvIFNldHRpIDx2c2V0dGlA
YmF5bGlicmUuY29tPiB3cm90ZToKPgo+IEZvbGxvd2luZyBhbiBvZmZsaW5lIGRpc2N1c3Npb24g
d2l0aCBBbWxvZ2ljIGVuZ2luZWVycywgaXQgdHVybmVkIG91dCB0aGF0Cj4gQVVESU4gYWN0dWFs
bHkgdGFrZXMgdGhlIGZ1bGwgMUtCIHJhbmdlLiBFeHRlbmQgJ21heF9yZWdpc3RlcicgdG8gbWF0
Y2gKPiB0aGUgZnVsbCBibG9jay4KPgo+IEZpeGVzOiBjODg3NDY0NzMxM2IgKCJBU29DOiBtZXNv
bjogYWRkIEFVRElOIGRyaXZlciIpCj4gU2lnbmVkLW9mZi1ieTogVmFsZXJpbyBTZXR0aSA8dnNl
dHRpQGJheWxpYnJlLmNvbT4KUmV2aWV3ZWQtYnk6IE1hcnRpbiBCbHVtZW5zdGluZ2wgPG1hcnRp
bi5ibHVtZW5zdGluZ2xAZ29vZ2xlbWFpbC5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1h
bWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFAC606A332
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 21:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1bZzW9kk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=f7r2rrhV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1gCuVn4hWxtqILgv6CthlvVV2Ur77QrBsj0e8dkkTgc=; b=1bZzW9kkEpSoCAQik3kXfC8FJI
	8OhFhKahoULp/IGSzOruv+DPx5REFABnH1UrQHCO4pq42+OySbx2D7IYKYZXLZtvaXdltGx/hxJgJ
	FIutlhMafWNy2+ZhlV4UGECtEDMsL/IBOEeoL/eVtEI1sQqhQPhZ9uouv7Ij5oYDgNk+czahG8vg0
	VmYl57E/ZCDSPt0xx+rt+KXfMgXobwI3JpyGZ7fYsqYfnZvXUQTsW3pBiSR6QCvD2BzKL8a9dl9R3
	nsDqFJ1wSZIMqU/MItRpqcPFmla7tw1eHXVrMIlnNKlZhwcC+ZJSTL+bEMaUXqgn3UwRlcgaM13ho
	d7GhdTpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEs-00000006ndj-3Wlm;
	Sun, 20 Dec 2026 21:14:42 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEq-00000006nct-2e4N
	for linux-amlogic@lists.infradead.org;
	Sun, 20 Dec 2026 21:14:41 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-681efff34e1so412210d50.3
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 13:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801279; cv=none;
        d=google.com; s=arc-20260327;
        b=TAD8WCbncmg4FbxAmd70w8VQPLKTQfDFT2Io3EGJ+NrDTJXX+IY9q9/5jBvOIjrvHw
         L5VFUM9U54PzMFI03Tp8wbJaGI5BalrrynlvOM3gDOLD9lTy+dJrLYDpCkXRb8iqLhjm
         W0anF1YB+nRhcThre9sHAIja9J1p+uEoHh8yGoZpwAs59SMlx+mDwjKAkDQ7ExwrZJeG
         9I2lbD4HKGDXkm4Ewxcy/lFIW0nV/fpa7kwYjOaoCORixI6+ROxIw4bZ766INtAEjMyZ
         7MInfOS+TI/PzOJPmdReXce+YWfZhvv15JpOVtXAyNV8ABPuQFGqOrz4PTG5u2FI4eJ6
         izng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        fh=oObFC2sYMoqqEdS8f2UEg8j+C25xtOLdczhZgdJJHcU=;
        b=o5mAjlWRnOnAQF7q/xVRDwt61iQz9emTz1ge2zcZQHONfgA9kEwHB5vaHX6X2aBAOI
         2sCNqathXsuMI4kL7yzLWWqssl+6EubRAf0h6oHPA6vGicQeIG2YNhtkYf8KjDiy5MzQ
         93zyXfH2IxJA+XRMtfI/zq9AvalUgXmP2opBGh9Ol6qiz6pfMXQvoLsBFznHPQC9MB5n
         olakkaIo33dZP6vEX7Ox0/NzquI9anB0u2QX+jqb1D9jDDST//4xnHrR9KNSDjH1Uw7z
         h1lNAbvdsI0rG0vLD/nPiY+s8BKHrR4odh9MozXJckUaA8ftuqiLQ58dvxL/JShpnm0w
         ELZQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801279; x=1798406079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=f7r2rrhVTU3Hm2WMiCZ8y3Z+wycwv5iHoUzXw6yF/ObBB8nQSDY4ZirvldoyzgpE0O
         QUqWCDOcZrXvO4wExGLiftTkzyTUQnWlC4hKS0LJXnUVaqcZZ0tu40lgq5NIsj22GbUV
         5srbjObZFvxfVm+PlqoBBk3tBRID2UZPEbY1od2mLFUJcI+aNud4FIiPMjm5I683CPuH
         YJ2MdAALs/BaKqkVXH1a6lbs/V/MBz2Cdb7morseV7BCvc8/tjyF8JnJCIsY006FTmhz
         wrYq0oI5wjqITIHucpyRvyB8HtSr9cdQqOGgxDk9xjGAXjFaMdozPVDjWeK/k8nnp8Du
         b5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801279; x=1798406079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=d524kMUrux7h7Kksq5lduspnE8nS1Llhz9UmjcRC6Kx7WvXGpA/kwoubXm51qdkDln
         rkHO3f7VqW5OYVeSeDrPm/Dz2fZVgdxUwwFDkKX77WvjkbTS0goX1CuTpLdE9yEXKBPe
         xE7vyQqddM9eH/Oh2fa4lKp7rOOjIdtUsnzb5YyB2FTe+Je8i8+CEeriqqFl5vgjMJqp
         Q8RKuUjJelk3zkwS+Rxj1aoqiDRShBoQ72l61VFqNUsOArfXHNviFsbWbM0kaCVOfz5X
         JatedqO8KBhfpc2HiXjTmn4G9XNIE4UC9TZwEdJj6Z4/uweVkWfpEFnbrhSWBpW3mPZ9
         z5GQ==
X-Forwarded-Encrypted: i=1; AL+hErG+9TN1LTLYlPvoxkQZmHiEoVjhuRcEjpGhjmMb7FA+7d13/6KfBgIH0xkR2gKyy42BLwKL5cqJZyqLr+dk@lists.infradead.org
X-Gm-Message-State: AB4q+uETUgkgEpANEpt6ItASqp7jIj+9wlTKbZxv/3w3i6GqEv8fvdcR
	17c9Qn9xqWzQ2ySJKAgOTsyWjNZswMdiiH1UKZIX3VMP+0G9FMi5uNSjadMDUNtN0o5a66MIDmH
	EN2OTv/utYpYjjqoXrnbRpmLTNy9HoBg=
X-Gm-Gg: AZFdTZcUWP2MFn4tVRdiJKvdw2+vm2kibYfwrzm/u/OcUsUpJ5bGwWBBlEU7lzallB8
	XIc92gNUsTlCZxmM08dKLPEIXsY0YKaol+01LnJWpeuvM2FE9zPQqLLUJRcZoEJ1w/88PZO9i2x
	TI/ADAXqqItmMOkxmf8/Z2VHD2z9awidITsMzAgB3xYTQXm8crdu2WZpUuhZV21dFSCz6hkzrNd
	NFNpCwGicFx1UeezVcuO3F3DdvV/cbmq4i049chsB3vMqe3xAR/txDEcYJHQBTVuf22aYGdNkBp
	QdjcQHV52mAEakVSEiW+Kbbs8os1LPEQJiHSObu/Rv43FFaERPpBWnQlubaGkmpR/xkImW0qIbn
	18gnQOTYWfOL/mLqR3/C+ehXCA2rMq4YaaPwpSMrWkJsMfdCl+7BUexVZ7rLt8MfOrTEx1+QCbL
	cg3Lv2c9qK2dHyIeagyf++b9cGN+tmJH6/gWRr
X-Received: by 2002:a05:690e:134f:b0:67b:ed25:6981 with SMTP id
 956f58d0204a3-681d9e6acc3mr1829651d50.77.1797801279277; Sun, 20 Dec 2026
 13:14:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:28 +0100
X-Gm-Features: Aa3M54p0YXmfV3Rr00YXiW1zFtFZkGkjZEURVx5T3QLSx1FlqBUTEtvSi77Ksqo
Message-ID: <CAFBinCARe+02EEow6vnpdCK3LKc3todJE=Zg6EHkFBk63Upj7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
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
X-CRM114-CacheID: sfid-20261220_131440_720387_2DB2C4E4 
X-CRM114-Status: UNSURE (   6.94  )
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
bHkgdGFrZXMgdGhlIGZ1bGwgMUtCIHJhbmdlLiBVcGRhdGUgdGhlIGV4YW1wbGUKPiBhY2NvcmRp
bmdseS4KPgo+IEZpeGVzOiA3ODk0ZGM4MGM0OWMgKCJBU29DOiBkdC1iaW5kaW5nczogYWRkIGFt
bG9naWMsZ3hiYi1hdWRpbiIpCj4gU2lnbmVkLW9mZi1ieTogVmFsZXJpbyBTZXR0aSA8dnNldHRp
QGJheWxpYnJlLmNvbT4KUmV2aWV3ZWQtYnk6IE1hcnRpbiBCbHVtZW5zdGluZ2wgPG1hcnRpbi5i
bHVtZW5zdGluZ2xAZ29vZ2xlbWFpbC5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxv
Z2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53B5606A322
	for <linux-amlogic@archiver.kernel.org>; Sat,  5 Dec 2026 22:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MDF9MzjS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnRRLsCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/pPCqWJvCZNLXXPxwB0o/yvcyQqxEcIshQWsfsXDucY=; b=MDF9MzjSpa/2ckgQKfT6VDmmB1
	UKExFPfMFtyZSiPg+ujOXJ8JI7vX8FvZgdBlgtmjaTCqzz3niYT5E7NVwZDUgY23OlB7XSqXecp+i
	tIt6gIm/G7cUq7vwMZkEOu8yYXVhbCzHt1UBDlRdcIjZUgITYKLKHLGOSdOpdQ41pEHUXz1byQaoR
	+l2ZQRzGYhTadWbsh2+/kHG0COdzMH0E5gHRHi8N7M7jGJsv23ScrLtVJoWMZjKv/JkUhoczuqY3j
	hiscVBho4wK8AGAlbB/XIJ9r7MLT/jLCGjMOavLy+kqt7RHrkKI+mJTcEolIdojjRHKIYutVxtDHr
	O9kzx2MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxrc-00000002vQi-3nfh;
	Sat, 05 Dec 2026 22:04:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxrb-00000002vQ3-3ECp
	for linux-amlogic@lists.infradead.org;
	Sat, 05 Dec 2026 22:04:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0D4761186
	for <linux-amlogic@lists.infradead.org>; Sat,  5 Dec 2026 22:04:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AD41F00A1E
	for <linux-amlogic@lists.infradead.org>; Sat,  5 Dec 2026 22:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508254;
	bh=NvIzIy3zO01C89ApXQe/Xz4tCZRdGegdB+XzsyPcVUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jnRRLsCUMQV3p+cUHIBKqvBb32nqe304FPb5Y0ApIOjB5obcm2wJGfr9FH83dRLIR
	 uGVexAaxLlX84bsWbI5EI7UTMoSwQlsvKkNERyjwtbTLHLJQZ8mEnyj/W2VGLziQsL
	 xaoA4hboDmE7ijZi4Vmc3SwHhETp/QjvKw+RBqSblLqvVO+F8q5dzX/fVAFYuUiMNJ
	 x0/ZcsgXVW8v6qXW2sPrajBa33sVLnfButwB2Se4kbovQRAx2YxJyVQvuE+2KqDVva
	 5cdPQN6ZBivxXlugNxy+esWQ0LYw7xcgOX2jDyQLhmOFErljlm2hkmCbvESOzlUHpV
	 y1geEm9O1g40A==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so1270668e87.2
        for <linux-amlogic@lists.infradead.org>; Sat, 05 Dec 2026 14:04:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/ganjuBiUBtsM/09oz/bfyxrgJ6neTssv/lomClDnu/LiGNlSaCHyt45XX+0MMVDWf7SBlIn368p3MdzC@lists.infradead.org
X-Gm-Message-State: AB4q+uFicCgWLxcf2JwPqZvRjPl8VoyhJT1yHEeMV+qnFpBqVVv/PVvW
	ooHi5dP4WmYNrf2QOw6cx2N6xINVe9b3KycntV6q6xK9KVwyihiqlFxKIcwuP9azTnoyj0tj4UR
	fr9e34xU0gcsESXZ8uvsTuWqCS9hJIPs=
X-Received: by 2002:a05:6512:2352:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c3861768bbmr1568038e87.24.1796508253488; Sat, 05 Dec 2026
 14:04:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126132800.4091071-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261126132800.4091071-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:04:00 +0100
X-Gmail-Original-Message-ID: <CAD++jLnfsup0gLzXDrmz7xTjV6n_u2gmkRx-hj5tm=pZUvgTzw@mail.gmail.com>
X-Gm-Features: Aa3M54rNdrAOARRVJAbjO0NU-ukcvmwP7hGYVJFu5PlZlWaCpy082sR2KkeiGMg
Message-ID: <CAD++jLnfsup0gLzXDrmz7xTjV6n_u2gmkRx-hj5tm=pZUvgTzw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: amlogic-a4: Fix potential use-after-free on cleanup
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: xianwei.zhao@amlogic.com, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	linux-amlogic@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMjoyOOKAr1BNIFRpYW4gWHVlY2hlbgo8MjAyMzAwNDYw
MDY0QG1haWwuc2R1LmVkdS5jbj4gd3JvdGU6Cgo+IEZyb206IFRpYW4gWHVlY2hlbiA8MjAyMzAw
NDYwMDY0QG1haWwuc2R1LmVkdS5jbj4KPgo+IEEgbGF0ZXIgYmFuayByZWdpc3RyYXRpb24gZmFp
bHVyZSBsZWF2ZXMgdGhlIGVhcmxpZXIgR1BJTyBjaGlwcwo+IHJlZ2lzdGVyZWQgd2hpbGUgZGV2
cmVzIHJlbGVhc2VzIHRoZWlyIGJhY2tpbmcgc3RvcmFnZS4gU3VjY2Vzc2Z1bAo+IHVuYmluZCBh
bHNvIGxlYXZlcyB0aGUgY2hpcHMgcmVnaXN0ZXJlZC4KPgo+IFVzZSBtYW5hZ2VkIHJlZ2lzdHJh
dGlvbiB0byByZW1vdmUgdGhlIGNoaXBzIGJlZm9yZSByZWxlYXNpbmcgdGhlaXIKPiBiYW5rcyBv
biBib3RoIHBhdGhzLgo+Cj4gVGhpcyBpc3N1ZSB3YXMgZm91bmQgYnkgb3VyIHN0YXRpYyBhbmFs
eXNpcyB0b29sIHVuZGVyIGRldmVsb3BtZW50Lgo+Cj4gRml4ZXM6IDZlOWJlM2FiYjc4YyAoInBp
bmN0cmw6IEFkZCBkcml2ZXIgc3VwcG9ydCBmb3IgQW1sb2dpYyBTb0NzIikKPiBTaWduZWQtb2Zm
LWJ5OiBUaWFuIFh1ZWNoZW4gPDIwMjMwMDQ2MDA2NEBtYWlsLnNkdS5lZHUuY24+CgpUaGFua3Mg
VGlhbiEgUGF0Y2ggYXBwbGllZCBhcyBub251cmdlbnQgZml4LgoKWW91cnMsCkxpbnVzIFdhbGxl
aWoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

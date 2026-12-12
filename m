Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E69B606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 23:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZjlLO+Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnw3voC2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kr+z3PaQXyn9m4PUJOjmDTXj4ZV+PSkIj2ioftxW7tM=; b=rZjlLO+QK7o8FtyCrIfkFvmqea
	U+IXHd5S1fp3QWj8MWmkldp66YvTaPHSyIm7b9wBW6lLtaySH1SuaEeFtROZDbNwR6aeoklfqVUG5
	JmMY+0RMP2l6aZyKYCVHFh1onk2Eb6XijLd2Z3Gn0O5enarCod+eOxS7CELCdX283nt5R9ObcEJL9
	w0gwduAlGqygRZy9bFg2whrn7sh+W9zdWVSP5aqk5laCYJ4EZrDQURSKwtOS4NLvcYb7P9imrsKOM
	KMGe2054FXc27uAlSZMi82T9O3ltiFol5HwjCv6W0Oo91s/ry+1+FVtZunxdtwukxcrYpIgY9jxC9
	pFsKyFAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWPz-00000003jik-3Q2l;
	Sat, 12 Dec 2026 23:22:19 +0000
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWPw-00000003jhh-03bY
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 23:22:18 +0000
Received: by mail-yw1-x1133.google.com with SMTP id 00721157ae682-8b30cbfa628so10154717b3.0
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 15:22:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117735; cv=none;
        d=google.com; s=arc-20260327;
        b=qpe8fuD3BqsAC7yanLeJUN6Qx4mbmgYqPaO/uZxn54JVtghZIkzzRu6g/2rvyNd0AD
         T6BZhRV+6+3u3Oa5MXEqp9x0TtvailzlumJVhNlq3a46B3AoLH10x3flGGwhm2+oEYD8
         6AsycBZ+AE2PlNUOhKVatal2SPXW2dXF/v6q15Ume0TzPeVeOHI5bYSUg645I8xkxlGL
         PA2MQltuLs41xKosvOvSmqEuQdASMoguzGpbEfg0KM2wHqjlhgA2zHoWCdepPLhT6KFi
         REcsuImaOmXrcow0JbB9An5GDnL+4Ezm/4jdJ+NzqzwO2H/clEYUssxl7NjPrTRZN9jZ
         52QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        fh=H4Vv7UZiOFrosZadPO1ZuRtgL7ljhgNgzt3+aNerYEU=;
        b=payniW2Q51I1FTGk3BBzadPgH0VrSzQ37dATUv49D6fId4hUeiR7+0ylGt9wQDwYTQ
         3aenIvup0jvE0XMwuCewAiTHFqkXZ8tj8dmWszK6y8W3PYFA8EtKi1ic1ZocGJR8iFFM
         a8P4B7gvgeRZ/fER7w4AQWv2HzH+XFI6aQIKvsCvLd4ApDVQGzCDoUAhQstIGlnJ4dwm
         cWJ11c1T4aHthPijYK8ZJYxlMpEw0x85mIjvn6qw4fE2vVVnWJHOGWUHlkD2pL4vuM2l
         bx4oXr9zAho5JoEiV/01tpBvMkAf4E3sb1i6GOCy32KC5RhcB8awGrcaB0A61oQujzvq
         aQ2Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117735; x=1797722535; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=Vnw3voC2CV9fypowpY0+lx65e4eEhviQMy6yokKg+hYTwcwgwFkcwkQf/3po6S/94g
         6g51wfmulfHlZDoGFrJSHmwmfZPhRmEQ7stxpYyqyo4VLsBqcVeutYa1jNd9aMOv3TQl
         GAGLhLyydi1idu8R3Lag+bsL8SSHzzNK0zI62uhZTO9p2kaZCzSqoGcsJBQliHz9h9PH
         9fRgoPMDu17HXGqQibOH3MlwHq+cEm6/wCcczX2XMoABVpMHNNm7IIngLv+a5ObCE04b
         r6ZkDeku129cytWS/VpNC0fk3ScT+oovWv97aNeU/BdIpUXBIoEY8gNwiuooaUtHT9aI
         GfMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117735; x=1797722535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=zGraNIrOP1nTUYFCZN0pHqrnyJkjCKtVOl3uDgzpjxW9MWZnbfgvWe5MAfeXmtEYKk
         RBFZONn32Zs+AY80pd3LRGqQBDK9owGH1IpHVG8TU7YMHgTvNR9UJ+6QVWCN28cZnZ2T
         IKjcdYtK5BERJnsyrqHKyqKJxO6VwlQWZfKnSCHkzNFfogk8xw6/V/8rJMJ9Epk2gGE0
         nkev+mnyRMWusilo7oZVHxur3WEDppDoJWju08DpRaNXROQ2fF3K3hkxs6WjeNIFIKKa
         LIMZlFBPp3mmvzbSnzbERFlVGrne/mYEiyQhD6q2PwJcoYPliPM+Z6SfGENBxjrnYd0J
         aIQA==
X-Forwarded-Encrypted: i=1; AL+hErGzUB5rduywGMuxjlcx/7apbTVcAyktOb3Q1/KU+QYk5Dk96YFeNQQEOpUPUldKq//n7nhi+jal0e0X/ZFt@lists.infradead.org
X-Gm-Message-State: AB4q+uEdpStNeXQflQAw8RsEMB5FwoLvJ8w2TyRE/BhIhABAJNjCPxrA
	NBG+31p4tZ6vBgK4QVEkRFAca0KiUrfS1WJVQoAKJVtxXNC1bJCx1UOxg2fGQ591hgYqRl+KejQ
	QjJMa6ivWkxTjmIwMqs7Q351rGWPVpW8=
X-Gm-Gg: AZFdTZceDkrjEyMVmo3JzmGCrbZJviIGm9KEUN2JmytB0n7qbpl2VKzc/RGW6SuWOBs
	MB4jIrBSs4rTQc7EZ5UZ2kk/vF50PGq4QwTY9PdZEtXuGzffOVOCE8f9SJfLADHsaJBsh15E3hd
	0SXEsfeej/g8P9YHUykNhJCtsNHeuxWkcMCBLhlRwqvmPYX+hFh6z/m02eWFL22Cc3C/Qq7c7gl
	MTIVOOSQmDxFMHSaAmk5tQfluiFAYTLNt2oqbPrJiDkaRpXJ3tlgnI0KqJWa4x2vKeP09HDBWpx
	K/sGZNaJCBPfvQVvAOD1IZXVmBgk9ej8aFkDkAJrccLfHGVsIx+9eU6Mbm8Sh14aGqZvQKKGp7z
	lNwi8I7oo+pr2s56bw3MQh6KW22Xn849C7mMNnSuVRpo/tgjhVzbTEOna+XWAOypl/rp6LMg=
X-Received: by 2002:a05:690c:a213:20b0:8b4:c9bc:e129 with SMTP id
 00721157ae682-8b77272fa4dmr7062127b3.49.1797117734681; Sat, 12 Dec 2026
 15:22:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212055706.33695-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:22:04 +0100
X-Gm-Features: Aa3M54o4edtf75bcEdcJ9HEP5yE-j-Ry0Uuejgkbesf1QS5Qg9hcCEe3YWsd6E0
Message-ID: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_152216_062009_CEE67CD3 
X-CRM114-Status: GOOD (  14.56  )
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

T24gU2F0LCBEZWMgMTIsIDIwMjYgYXQgNjo1N+KAr0FNIFNoYW5TaGFuWmhhbmcKPHNoYW5zaGFu
emhhbmc3MTFAZ21haWwuY29tPiB3cm90ZToKPgo+IG1lc29uX214X21tY19pcnEoKSBpcyB0aGUg
cHJpbWFyeSBoYW5kbGVyIG9mIGEgdGhyZWFkZWQgSVJRLCBzbyBpdCBydW5zCj4gaW4gaGFyZGly
cSBjb250ZXh0LiAgSXQgcmVhZHMgdGhlIElSUSBzdGF0dXMgYW5kIGNvbW1hbmQgc3RhdGUsIHJl
YWRzCj4gdGhlIGNvbW1hbmQgcmVzcG9uc2UgaWYgYSBjb21tYW5kIGhhcyBjb21wbGV0ZWQsIGFu
ZCBhY2tzIHRoZSBwZW5kaW5nCj4gaW50ZXJydXB0cyB0aHJvdWdoIHRoZSBNTUlPIHJlZ21hcC4K
Pgo+IE9uIFBSRUVNUFRfUlQgdGhlIGRlZmF1bHQgcmVnbWFwIHNwaW5sb2NrX3QgaXMgc2xlZXBp
bmcsIHNvIHRob3NlCj4gcmVnaXN0ZXIgYWNjZXNzZXMgY2FuIHNsZWVwIGluIGhhcmRpcnEgY29u
dGV4dC4gIFNldCAudXNlX3Jhd19zcGlubG9jawo+IGluIHRoZSByZWdtYXAgY29uZmlnOyB0aGUg
TU1JTyBidXMgdXNlcyBmYXN0IEkvTywgd2hpY2ggbWFrZXMgcmVnbWFwCj4gc2VsZWN0IHRoZSBy
YXdfc3BpbmxvY2sgaW1wbGVtZW50YXRpb24uICBUaGUgY3JpdGljYWwgc2VjdGlvbnMgb25seQo+
IHBlcmZvcm0gc2hvcnQgcmVnaXN0ZXIgYWNjZXNzZXMuCj4KPiBob3N0LT5pcnFfbG9jayBzZXJp
YWxpemVzIHRoZSBjb21tYW5kIHJlZ2lzdGVyIHNlcXVlbmNlcyBiZXR3ZWVuCj4gbWVzb25fbXhf
bW1jX3N0YXJ0X2NtZCgpLCBtZXNvbl9teF9tbWNfaXJxKCkgYW5kIHRoZSB0aW1lb3V0IGNhbGxi
YWNrLgo+IFNpbmNlIHRoZSBoYXJkaXJxIHBhdGggYWxzbyB0YWtlcyBpdCwgY29udmVydCB0aGUg
bG9jayB0byBhCj4gcmF3X3NwaW5sb2NrX3QgYW5kIHVzZSB0aGUgcmF3IGxvY2sgdmFyaWFudHMu
ICBCZWhhdmlvciBvbiBub24tUlQKPiBidWlsZHMgaXMgdW5jaGFuZ2VkLgo+Cj4gRml4ZXM6IDU5
NDcyZThjMjk0MyAoIm1tYzogbWVzb24tbXgtc2RpbzogU3dpdGNoIHRvIHJlZ21hcCBmb3IgcmVn
aXN0ZXIgYWNjZXNzIikKPiBTaWduZWQtb2ZmLWJ5OiBTaGFuU2hhblpoYW5nIDxzaGFuc2hhbnpo
YW5nNzExQGdtYWlsLmNvbT4KT25seSB0d28gZGF5cyBiZWZvcmUgeW91J3ZlIGJlZW4gd29ya2lu
ZyBvbiB0aGUgbWVzb24tbXgtc2RoYyBkcml2ZXI6IFswXQpZb3UgdG9vayBTZWJhc3RpYW4ncyBj
b21tZW50IGZvciB0aGUgbWVzb24tbXgtc2RoYyBkcml2ZXIgYW5kCmluY29ycG9yYXRlZCBpdCBp
bnRvIHYyIG9mIHlvdXIgcGF0Y2guCkRpZCB5b3UgY29uc2lkZXIgdXNpbmcgdGhlIHNhbWUgYXBw
cm9hY2ggZm9yIHRoaXMgcGF0Y2ggYXMgd2VsbD8gV2h5CmRpZCB5b3UgZGVjaWRlIGFnYWluc3Qg
aXQgLyB3aHkgY2FuJ3QgdGhlIHNhbWUgYXBwcm9hY2ggYmUgYXBwbGllZApoZXJlPwoKClswXSBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEyMDkxNjExMzAuUXoyVm50MHBAbGludXRy
b25peC5kZS8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFt
bG9naWMK

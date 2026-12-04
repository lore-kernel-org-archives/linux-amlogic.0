Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F74C606A32C
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IWzSSzaK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKC5V8rd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KwRdFkBH76uSOOVCpSN1wFX+CP0Et5YjTnSXvLfHVWA=; b=IWzSSzaKM1+wtqsruXebe+VHTQ
	cTqEbOXSx35WqTygeLuXnBhnT2fbE9fFRW3PbyG7k8MqcJCWHD/h18BHbjEZGrLTZpqOqoQz5sstL
	23Zit/dC1dGdh5qSg0rPF87OHPfs8oNXrOge34MDOFebcfbFwnCYwyRyhxQFsfhCKv6fz/9QIA97l
	h1077f7YX0d6rNK9dGeiECGSc7dQvG5hHyfY/V2+tfkIMq8olN6iyb5lIiKbDxAR3+RHgDQD1oPwI
	hvAiUVkLMsS9w6GBj65W/+Xz9HHbLYjqFbS7R2CWNoXudzQ437KJu/mztJk15KMmH+AZDqCKT8u3G
	VMYQrD1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOgJ-0000000H87D-1294;
	Fri, 04 Dec 2026 08:30:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOgI-0000000H86u-2sCP
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:30:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 271924245B;
	Fri,  4 Dec 2026 08:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96091F000C2;
	Fri,  4 Dec 2026 08:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373014;
	bh=xVfRNFpExVHIbBikvYXFXci3DkU2zs15eX0y3pUkdmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YKC5V8rdncuZWLY4eLUHnltM/HuhPYyjxm5DhR1JmqMr91Du4wfLGWPlGEBxrycuw
	 acZAbnSF3h6yQbFhLPuq+6yzIlSQch3U9Aoub5VsLsAvBZputUUm0nAKbRC2rvYFtr
	 HCLUGH5quzRw/tUFNMvtJb1aspwcRXAWsGd2h8IapUCU2cye/gul4QmWSxOD9amPfU
	 lUUnYwgqOod8Pyj9QET6hyg7kNQuMiR+s6eaklcdKIppVxmF88niL0q5dZgghb6tNN
	 fxEnVgbX6biCEdL9XQ4z1LpRRKJOx9ATMvIIjXYGLkSYarxERkUvOvtn1Pa/CUJnTq
	 2yiFQRw3w3ZHQ==
Message-ID: <sashiko-outbox-249394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] drm/meson: serialize OSD state updates with the
 IRQ
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
 <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
Date: Fri, 04 Dec 2026 08:30:13 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21lc29uOiBtaXNzaW5n
IEZpeGVzIHRyYWlsZXIgZm9yIHByZS1leGlzdGluZyBJUlEgbG9ja2luZwogIGJ1ZwotLQoKY29t
bWl0IGI2YzI5MWE2ODQzMDI0NGQ4ZGMwNzk1MGNiY2U0MGZhZTkzYmExOWIKQXV0aG9yOiBHdWls
bGF1bWUgTGEgUm9xdWUgPGdsYXJvcXVlQGJheWxpYnJlLmNvbT4KCj4gZHJtL21lc29uOiBzZXJp
YWxpemUgT1NEIHN0YXRlIHVwZGF0ZXMgd2l0aCB0aGUgSVJRCj4KPiBVc2UgZXZlbnRfbG9jayB3
aGVuIHRoZSBJUlEgY29uc3VtZXMgdGhlIGNhY2hlZCBPU0Qgc3RhdGUgYW5kIHdoZW4gYXRvbWlj
Cj4gZmx1c2ggcHVibGlzaGVzIHRoZSBjb21taXQgZmxhZ3MsIG1hdGNoaW5nIHRoZSBsb2NrIGhl
bGQgYnkgcGxhbmUgdXBkYXRlLgo+Cj4gQ2xlYXIgdGhlIGNhY2hlZCBlbmFibGUgc3RhdGUgdW5k
ZXIgdGhlIHNhbWUgbG9jayBiZWZvcmUgZGlzYWJsaW5nIHRoZQo+IHByaW1hcnkgaGFyZHdhcmUu
IFRoaXMgcHJldmVudHMgdGhlIElSUSBmcm9tIHByb2dyYW1taW5nIGl0IGR1cmluZwo+IHRlYXJk
b3duIGFuZCBwcmVwYXJlcyB0aGUgc2hhcmVkIHN0YXRlIGhhbmRsaW5nIGZvciBhIHNlY29uZCBP
U0QuCj4KPiBTaWduZWQtb2ZmLWJ5OiBHdWlsbGF1bWUgTGEgUm9xdWUgPGdsYXJvcXVlQGJheWxp
YnJlLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVzIGEgcHJlLWV4aXN0aW5nIHJhY2Ug
d2hlcmUgbWVzb25fcGxhbmVfYXRvbWljX3VwZGF0ZSgpIGhlbGQKZXZlbnRfbG9jayB3aGlsZSBt
ZXNvbl9jcnRjX2lycSgpLCBtZXNvbl9jcnRjX2F0b21pY19mbHVzaCgpLCBhbmQgQ1JUQwpkaXNh
YmxlIGFjY2Vzc2VkIHRoZSBjYWNoZWQgT1NEIHN0YXRlIHdpdGhvdXQgaXQuICBTaG91bGQgdGhp
cyBpbmNsdWRlOgoKICBGaXhlczogYmJiZTc3NWVjNWI1ICgiZHJtOiBBZGQgc3VwcG9ydCBmb3Ig
QW1sb2dpYyBNZXNvbiBHcmFwaGljIENvbnRyb2xsZXIiKQoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNC1tZXNvbi1nMTJhLW9z
ZDItdjQtMC1hZDM1NjM0MGRiZDZAYmF5bGlicmUuY29tP3BhcnQ9NwoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxp
c3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

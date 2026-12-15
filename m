Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFD7606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lAcnQi+i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRFlRcuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fHUudoidIj0efW9aXjFMws7q6T0XOssaNBD5/Zfx5Bo=; b=lAcnQi+i+2Ciurcb8yIyQyhjDF
	vQ2mQ10x/L7/856/vudbV12DqQazfbDy534NbqBfL+S/3wEfSoO2Kznmyp7reaPxcI4lBCYvy/eCz
	Hj0lO5pyrNaRAqMPWl3kQNOmU8Att2Bv7L88g8ivUHzXTgR0TG8/8C5hXqecMw5ZbDYrn91FxoA1P
	2qbZxsIRTy6g9YmftgDp/09Jgkcup5ZxXYP051drdbFBV1z+afYcfmR4i7kqLkFV6FgzgRJt5Qyyp
	UJXTBBs6+VeTKyTcCPbUl54StqKaaKlNof0tjc3FEW13MjgEwGkgSw5DSJlB+6uvdffT28F/Wy6Tw
	TA7ckyAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbdv-0000000BoWZ-2MfB;
	Tue, 15 Dec 2026 23:09:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbdt-0000000BoWN-30yg;
	Tue, 15 Dec 2026 23:09:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D84AB60CF5;
	Tue, 15 Dec 2026 23:09:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261FB1F00936;
	Tue, 15 Dec 2026 23:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376148;
	bh=yB+tjGyIzACvC1K+igcEYu8HewM1kxjSIiDAdqFYVIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GRFlRcucR/m2zIKrkEljC+zncJngUqAkBDrfFTGzPHS7V16CJ0RvPKJ0m5vP8nbHH
	 2wISEIhgTVWDh6Q5kj5pdOv2mE5Hdx9TiRHGCs7ZC5vd7QBd6ZFBXgydpgzH7DEeah
	 Bl03WvQyZNZClApiJuwt1JARa44wiub+1rgGixwfSZBEiXO1AgSB4dW58rl1c/q/yj
	 t36TGqLs2KcXK3EneaO5Pcf1R2xA1EGjXOnCz/dEbD0F5MVSYs6QtumYzr2glWIiWG
	 Y1Ivne/ZtxJ3GH2JF0LUzqMt9oZE5NXSJZaF7sY66DpGg1eFjJjXFQ0YwuRQAYB7XW
	 XpkHbhdzZhbKw==
Message-ID: <sashiko-outbox-271566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the
 M.2 slot
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261215230037.460215-8-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-8-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:09:07 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gUENJOiBtZXNvbjogc2ls
ZW50IFQ3IERNQSBmYWlsdXJlIHdoZW4KICBDT05GSUdfRE1BX1JFU1RSSUNURURfUE9PTCBpcyBv
ZmYKLS0KCmNvbW1pdCA3ZjczZjcyNDI5Yzg2ZDQ2Y2U0ZDkyNjc2MTViYmY1OWJhYjg2YmRjCkF1
dGhvcjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKYXJtNjQ6IGR0czogYW1sb2dp
YzogdDc6IGtoYWRhcy12aW00OiBlbmFibGUgdGhlIE0uMiBzbG90CgpUaGlzIGNvbW1pdCBlbmFi
bGVzIFBDSWUgQSBhbmQgaXRzIFBIWSBmb3IgdGhlIE0uMiBzbG90IG9uIHRoZSBLaGFkYXMKVklN
NCwgcmVzZXJ2aW5nIGEgNjQgTWlCIHJlc3RyaWN0ZWQgRE1BIHBvb2wgYmVsb3cgNCBHaUIgZm9y
IGl0LgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMt
dDctYTMxMWQyLWtoYWRhcy12aW00LmR0cyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9h
bWxvZ2ljLXQ3LWEzMTFkMi1raGFkYXMtdmltNC5kdHMKPiBpbmRleCA5MWY4MWY3OTQ5YmY4Li45
OWY0NDI1OTk3Mzc4IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9h
bWxvZ2ljLXQ3LWEzMTFkMi1raGFkYXMtdmltNC5kdHMKPiArKysgYi9hcmNoL2FybTY0L2Jvb3Qv
ZHRzL2FtbG9naWMvYW1sb2dpYy10Ny1hMzExZDIta2hhZGFzLXZpbTQuZHRzCj4gQEAgLTQzLDYg
KzQzLDEzIEBAIHNlY21vbl9yZXNlcnZlZF9ibDMyOiBzZWNtb25ANTMwMDAwMCB7Cj4gIAkJCXJl
ZyA9IDwweDAgMHgwNTMwMDAwMCAweDAgMHgyMDAwMDAwPjsKPiAgCQkJbm8tbWFwOwo+ICAJCX07
Cj4gKwo+ICsJCXBjaWVfZG1hX3Bvb2w6IHBjaWUtZG1hLXBvb2wgewo+ICsJCQljb21wYXRpYmxl
ID0gInJlc3RyaWN0ZWQtZG1hLXBvb2wiOwo+ICsJCQlzaXplID0gPDB4MCAweDQwMDAwMDA+Owo+
ICsJCQlhbGlnbm1lbnQgPSA8MHgwIDB4NDAwMDAwPjsKPiArCQkJYWxsb2MtcmFuZ2VzID0gPDB4
MCAweDAgMHgwIDB4ZTAwMDAwMDA+Owo+ICsJCX07Cj4gIAl9OwoKWyAuLi4gXQoKPiBAQCAtMzU0
LDYgKzM2MSwxNiBAQCBtYXAgewo+ICAJfTsKPiAgfTsKPiAgCj4gKyZwY2llX2Egewo+ICsJbWVt
b3J5LXJlZ2lvbiA9IDwmcGNpZV9kbWFfcG9vbD47Cj4gKwlyZXNldC1ncGlvcyA9IDwmZ3BpbyBH
UElPSF8zIEdQSU9fQUNUSVZFX0xPVz47Cj4gKwlzdGF0dXMgPSAib2theSI7Cj4gK307CgpbU2V2
ZXJpdHk6IE1lZGl1bV0KQ2FuIFBDSWUgZW5kcG9pbnQgRE1BIHNpbGVudGx5IGZhaWwgaGVyZSB3
aGVuIENPTkZJR19ETUFfUkVTVFJJQ1RFRF9QT09MCmlzIGRpc2FibGVkPwoKUENJX01FU09OIGlu
IGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL0tjb25maWcgZG9lcyBub3Qgc2VsZWN0IG9yIGRl
cGVuZApvbiBETUFfUkVTVFJJQ1RFRF9QT09MLiAgV2hlbiBpdCBpcyBvZmYsIGZkdF9pbml0X3Jl
c2VydmVkX21lbV9ub2RlKCkKc3RpbGwgcmVnaXN0ZXJzIHBjaWUtZG1hLXBvb2wsIHNvIG1lc29u
X3BjaWVfdDdfb3Blbl9kbWFfd2luZG93KCkgKGZyb20KY29tbWl0ICJQQ0k6IG1lc29uOiBhZGQg
VDcgc3VwcG9ydCIpIHN1Y2NlZWRzIGFuZCBwcm9iZSBjb21wbGV0ZXMuCgpXaGVuIGVuZHBvaW50
cyB0aGVuIGVudW1lcmF0ZSwgb2ZfZG1hX3NldF9yZXN0cmljdGVkX2J1ZmZlcigpIHJldHVybnMK
ZWFybHkgYmVjYXVzZSBDT05GSUdfRE1BX1JFU1RSSUNURURfUE9PTCBpcyBvZmYuICBFbmRwb2lu
dHMgdXNlIHRoZQp1bnJlc3RyaWN0ZWQgRE1BIHBvb2wsIHNvIERNQSBvdXRzaWRlIHRoZSA2NCBN
aUIgZmlybXdhcmUgd2luZG93IGlzCnNpbGVudGx5IGRyb3BwZWQgYnkgdGhlIFQ3IG1lbW9yeSBj
b250cm9sbGVyIGFuZCBjb21tYW5kcyB0aW1lIG91dC4KClNob3VsZCBQQ0lfTUVTT04gc2VsZWN0
IERNQV9SRVNUUklDVEVEX1BPT0wsIG9yIHNob3VsZAptZXNvbl9wY2llX3Q3X29wZW5fZG1hX3dp
bmRvdygpIGZhaWwgcHJvYmUgd2hlbiByZXN0cmljdGVkIERNQSBwb29scyBhcmUKZGlzYWJsZWQ/
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjE1MjMwMDM3LjQ2MDIxNS0xLXRhbnVyZUBsaW51eC5jb20/cGFydD03CgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0756C606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 20:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QjobXcCM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INT4HplM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fe2gwLkjzge9TS4KxcNFUSLdwb41IxR6gK8dmiYBIkI=; b=QjobXcCMltkZR7vgW7StdYMkSL
	xHz7mpPGrp2AUwFWN98nU6/u3DJAMx4kmqkgSmzlpLuwLSjwDc6VEmN65vU+w4FfRdhwpOHbWpnpn
	ZXcxhfVPjhf61UCU8mJ9R50UoX9TrFQiz2snoxiJYx7iZy2U0WvjkC/aIY+TsBBV+wnKFojjHZfAI
	DrawyU0Pio/dlbEJFljIIT1hoYGEnF89gHQvjyW14IPB5R45rKwjyl+1Su2lDwoAmuXIIu0knMhCv
	U/G1/vSEiEeAFkGTfvbBXIOT6TzXeAHRBl8cX8JvLatTicYoP8PrtP0y285u5a2qpLJuTTqZeObGi
	jRkckfPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUX3-00000009NPS-2siE;
	Tue, 01 Dec 2026 20:32:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUX2-00000009NPF-2PZy;
	Tue, 01 Dec 2026 20:32:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56F6140366;
	Tue,  1 Dec 2026 20:32:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65301F00893;
	Tue,  1 Dec 2026 20:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157176;
	bh=KDgoBuop+SxDfrwbKbjCT0T6nt2tP+8dn+Y42TOF8Sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INT4HplM9N2NjqoxMtFoa/uYejgAQgR7FiRhG1qAWBHsiH/4btZNzAtHTYCUnFNkk
	 bL+yqLUE2etut6ukyrDbr1uXIq+x4nTIxVc2USp7DD+smElXcmiuqXN5ZuxtR7oiIr
	 AKb7Aykm9I5wUIPnyY1v/k1qv5rNxSL+f9PO5luw5BoR4p2nqAWzVdehlCThmpYs67
	 9azb7mpw2tce4TiF9WP/ROOs90fJ6Kx2ghyeu6n7wiXzXxQ//4NeBT/neW70fMc0fE
	 AzwTWRXUUbg7+OeP00uNB5t+L0vJravUzo//NEic4XykgRKptAY457MLY7H+RjFnA5
	 LOMKh3m8WSD8A==
Message-ID: <sashiko-outbox-244207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXBB
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
Date: Tue, 01 Dec 2026 20:32:55 +0000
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogY29tbWl0IG1lc3NhZ2UgZG9lcyBub3QgbWF0Y2ggYWN0dWFsIERUCiAgY2hhbmdlcyBm
b3IgR1hCQgotLQoKY29tbWl0IGZjZjE4MjM4YjI2M2Y1NTBmMGIzYTc3YzViOGNlYTM5NDkwODJj
NTQKQXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCj4g
YXJtNjQ6IGR0czogYW1sb2dpYzogQWRkIEhETUkgVFggUEhZIG5vZGUgZm9yIEdYQkIKPgo+IERl
c2NyaWJlIHRoZSBIRE1JIFRYIFBIWSBhcyBhIGNoaWxkIG9mIHRoZSBISEkgc3lzdGVtIGNvbnRy
b2xsZXIsIHdpdGgKPiB0aGUgYW1sb2dpYyxtZXNvbi1neGJiLWhkbWktdHgtcGh5IGNvbXBhdGli
bGUgYW5kIHJlZmVyZW5jZQo+IGl0IGZyb20gdGhlIEhETUkgVFggbm9kZSB0aHJvdWdoICJwaHlz
Ii4KPgo+IFNpZ25lZC1vZmYtYnk6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFs
aWVsLmZyPgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29u
LWd4YmIuZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1neGJiLmR0c2kK
PiBpbmRleCA1YzJmZTlkYzRmODA3Li4xZTcyNDk1OGY0YzU3IDEwMDY0NAo+IC0tLSBhL2FyY2gv
YXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1neGJiLmR0c2kKPiArKysgYi9hcmNoL2FybTY0
L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZ3hiYi5kdHNpCj4gQEAgLTMxNiw2ICszMTYsNyBAQCAm
aGRtaV90eCB7Cj4gIAkJIDwmY2xrYyBDTEtJRF9HQ0xLX1ZFTkNJX0lOVDA+Owo+ICAJY2xvY2st
bmFtZXMgPSAiaXNmciIsICJpYWhiIiwgInZlbmNpIjsKPiAgCXBvd2VyLWRvbWFpbnMgPSA8JnB3
cmMgUFdSQ19HWEJCX1ZQVV9JRD47Cj4gKwlwaHlzID0gPCZzeXNjdHJsPjsKPiAgCj4gIAlhc3Np
Z25lZC1jbG9ja3MgPSA8JmNsa2MgQ0xLSURfSERNSV9TRUw+LAo+ICAJCQkgIDwmY2xrYyBDTEtJ
RF9IRE1JPjsKPiBAQCAtMzI0LDYgKzMyNSw4IEBAICZoZG1pX3R4IHsKPiAgfTsKPiAgCj4gICZz
eXNjdHJsIHsKPiArCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxtZXNvbi1neGJiLWhoaS1zeXNjdHJs
IiwgInNpbXBsZS1tZmQiLCAic3lzY29uIjsKPiArCj4gIAljbGtjOiBjbG9jay1jb250cm9sbGVy
IHsKPiAgCQljb21wYXRpYmxlID0gImFtbG9naWMsZ3hiYi1jbGtjIjsKPiAgCQkjY2xvY2stY2Vs
bHMgPSA8MT47CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyB0aGUgY29tbWl0IHRpdGxlIGFuZCBt
ZXNzYWdlIG1hdGNoIHRoZSBhY3R1YWwgY2hhbmdlcyBpbiB0aGUgcGF0Y2g/CgpUaGUgcGF0Y2gg
c2V0cyB0aGUgY29tcGF0aWJsZSBvZiAmc3lzY3RybCB0bwoiYW1sb2dpYyxtZXNvbi1neGJiLWho
aS1zeXNjdHJsIiBhbmQgcG9pbnRzICZoZG1pX3R4J3MgcGh5cyBwcm9wZXJ0eQpkaXJlY3RseSBh
dCAmc3lzY3RybCwgcmF0aGVyIHRoYW4gYWRkaW5nIGEgY2hpbGQgUEhZIG5vZGUgd2l0aCB0aGUK
ImFtbG9naWMsbWVzb24tZ3hiYi1oZG1pLXR4LXBoeSIgY29tcGF0aWJsZS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDEtbWVz
b24tZHJtLWNyZWF0ZS1oZG1pdHgtcGh5LXY2LTAtNWNjZGY1N2E2Y2Y1QGFsaWVsLmZyP3BhcnQ9
MTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

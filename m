Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C32606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 22:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xFc6c2qU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKzWzV0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j3KcMC1Lg+llC525MlnYFBRk/d2pqRMykCxMsca14Vs=; b=xFc6c2qUqu9g5UtSkzLOkdPiZw
	om1vcXzxxG8pwk3gaJq7XPCPSA7TZ49VjltASHmcEVBBEK+D0EmavVfeDr1F8Sa5Iu2+PuFgS2rKa
	8H/y3CXTbkn9Af4lLJLrP/Ex3GIr8UmtRJ04NaAQ8g2EMoakiQsN2YIuSyI8mauUn0aqgW8+/Lwwz
	+7hsUsFL6L9qXgDUo1K4OWgzV5M0fG8F7WyhIGnIoMzUbc19TKrf5QzID3SrqLgH1p5UiqmxGYoEc
	Fb/67HRgFD3liA5GlNVblyuy7CKfs6HsIeiRUqgsLQl0TnWHBVN+x6Gp1PYROJOh6/3dzR20bVrkf
	I1JXCr9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf2vr-00000005Njp-41dq;
	Sat, 19 Dec 2026 22:29:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf2vq-00000005Nji-460g
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 22:29:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE74C602BE;
	Sat, 19 Dec 2026 22:29:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609F81F000D9;
	Sat, 19 Dec 2026 22:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797719377;
	bh=Sqr63Rp6QEXXuWB1ENqG+x2Iy+DXn3eIVlL/eFeCr04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CKzWzV0z56hocUZzvo9ZC1wf2/Bt5EHxNpct9gtj/JAqsTkXyyqlLaKVq3Op3rfz2
	 7HUeYn20m+1GnSxQkcbg54OI3pMeZUC7XmlwdIHpqkRZ7qNezv4w1ypJExrIrY+Ynn
	 nKdpEmiGCwL4o+IzIJW5KlcomAIPH+7OBNbnHiq3xo3xk6u+Qfry9dGp3CYdWW6iUz
	 tmRJ2QCCNTvx4MM09ehihtEjy6pFTbMULKFs4o84EQ3oSBSL/6qn9MpUcNDM3WW/ih
	 4w826WHOZFKzeau/vqbBUVk1QC7lh6hWeX9wWNqAAwp8QARC+VfNXDwcLpKcr0+orM
	 VxNVpp5+pVrIA==
Message-ID: <sashiko-outbox-279864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] nvmem: core: deprecate reg_write callback with
 reg_write_const
To: "Link Mauve" <linkmauve@linkmauve.fr>
Cc: linux-amlogic@lists.infradead.org, imx@lists.linux.dev, Frank.Li@kernel.org, neil.armstrong@linaro.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261219222040.1846187-3-linkmauve@linkmauve.fr>
References: <20261219222040.1846187-1-linkmauve@linkmauve.fr>
 <20261219222040.1846187-3-linkmauve@linkmauve.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:29:36 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbnZtZW06IHVuY29uZGl0aW9u
YWwgZGV2X3dhcm4oKSBpbiBudm1lbV9yZWdpc3RlcigpIHdhcm5zIG9uCiAgYm9vdAotLQoKY29t
bWl0IDEyOWNjMDI1NDMxMDZmZTAzNWZiNmNmNTkyY2I5ZTgxZGUzMjA0YzUKQXV0aG9yOiBMaW5r
IE1hdXZlIDxsaW5rbWF1dmVAbGlua21hdXZlLmZyPgoKbnZtZW06IGNvcmU6IGRlcHJlY2F0ZSBy
ZWdfd3JpdGUgY2FsbGJhY2sgd2l0aCByZWdfd3JpdGVfY29uc3QKClRoaXMgY29tbWl0IGFkZHMg
YSByZWdfd3JpdGVfY29uc3QgY2FsbGJhY2sgdGFraW5nIGEgY29uc3Qgdm9pZCAqIGJ1ZmZlcgp0
byBzdHJ1Y3QgbnZtZW1fY29uZmlnIGFuZCBzdHJ1Y3QgbnZtZW1fb3BlcmF0aW9ucywgYW5kIGRl
cHJlY2F0ZXMKcmVnX3dyaXRlIHdpdGggYSB3YXJuaW5nIGluIG52bWVtX3JlZ2lzdGVyKCkuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL252bWVtL2NvcmUuYyBiL2RyaXZlcnMvbnZtZW0vY29yZS5j
Cj4gaW5kZXggMGRhNGM1MDlhZDQwZC4uZGJiNWQ2OTg3YmJmNyAxMDA2NDQKPiAtLS0gYS9kcml2
ZXJzL252bWVtL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbnZtZW0vY29yZS5jCgpbIC4uLiBdCgo+
IEBAIC0xMDYxLDggKzEwNjUsMTIgQEAgc3RydWN0IG52bWVtX2RldmljZSAqbnZtZW1fcmVnaXN0
ZXIoY29uc3Qgc3RydWN0IG52bWVtX2NvbmZpZyAqY29uZmlnKQo+ICAJaWYgKHJ2YWwpCj4gIAkJ
Z290byBlcnJfcHV0X2RldmljZTsKPiAgCj4gKwlpZiAob3BzLT5yZWdfd3JpdGUpCj4gKwkJZGV2
X3dhcm4oJm52bWVtLT5kZXYsICJVc2FnZSBvZiByZWdfd3JpdGUgaW4gbnZtZW0gaXMgZGVwcmVj
YXRlZCwgcGxlYXNlICIKPiArCQkgICAgICAgICAgICAgICAgICAgICAgIm1pZ3JhdGUgdG8gcmVn
X3dyaXRlX2NvbnN0LlxuIik7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIG52bWVtX3JlZ2lzdGVy
KCkgZW1pdCBhIHJ1bnRpbWUgZGV2X3dhcm4oKSB3aGlsZSBpbi10cmVlIHByb3ZpZGVycwpzdGls
bCB1c2UgcmVnX3dyaXRlPwoKRXZlbiBhZnRlciBjb21taXQgIm52bWVtOiBtYWtlIGFsbCByZWdf
d3JpdGUgY2FsbGJhY2tzIHRha2UgY29uc3Qgdm9pZCAqIgpjb252ZXJ0cyBkcml2ZXJzL252bWVt
LyosIDM3IGluLXRyZWUgcHJvdmlkZXJzIHN1Y2ggYXMgY21vc19kb19wcm9iZSgpIGluCmRyaXZl
cnMvcnRjL3J0Yy1jbW9zLmMgc3RpbGwgc2V0IHJlZ193cml0ZS4gIFRoaXMgbG9ncyBhbiB1bmFj
dGlvbmFibGUKd2FybmluZyBvbiBldmVyeSB4ODYgYm9vdCBhbmQgY2FuIHRyaXAgdGVzdHMgdGhh
dCBmbGFnIG5ldyBrZXJuZWwgd2FybmluZ3MuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE5MjIyMDQwLjE4NDYxODctMS1saW5r
bWF1dmVAbGlua21hdXZlLmZyP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dp
Y0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtYW1sb2dpYwo=

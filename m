Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F55606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 22:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z5rYg4/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aULx5E8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NeKNnB3C2DKn15Pp3d5avAbY8jDELVBYiu81gTo5+Uw=; b=Z5rYg4/75BoU4rCw2mZMRmF0CN
	Fk2+ey8UxizI95+8SzkCo/xbAlSjiZAzhbflmxcxGEoc/cXFeGgRckVf+rftpP8VaCNKj0jKYaeuk
	UETUBWYImhulJBf/D9xbLuqZOVNFoAhbc6sA5kx4IzRBsUD/oFrXLlxT+OBM2mvxLd3iJf/BsDQ5m
	xP0eO/O4oiEvxWDwFia3JOR7xir+3kO2XvO07ePttHaVz7otbuTWVT1ZIP4jv2E2cz748cmtqztfl
	k9B8O6rgPcZ00Z8YF9KV8/t7IF3E1RInve+G6ueoHG9SVOiLDppK26n5sLKMfjUZHqvyScBIlebZk
	zyyNurXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEyJ-0000000G5vE-3CWp;
	Thu, 03 Dec 2026 22:08:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEyF-0000000G5uZ-49i6
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 22:08:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7056360E3F;
	Thu,  3 Dec 2026 22:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B7F1F000C2;
	Thu,  3 Dec 2026 22:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335687;
	bh=8iIv5LZmZIxeAfdRwQHnxEGFmi9JJEHWkg1+YaII/B0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aULx5E8Ywcf2+cY0rUQWgoSIyienPf3l7zWe3eCtsD60eZyU4h1U45tfUn+5YACG/
	 btIbCM08cR5IFuPZLjNwT7pSPgj2SMF7+CzIIshhshD4QW5yC+gKrW3KICsMW+o8CG
	 boQ+gGWqQuHkICBT/1x4TYfAx+8Rn02C48oYm/yIbZvSA6uUHPpuoMLhh1kQkQKSLJ
	 DjSUMBYqNWFK6Kk7jr+yXw2yi4/OpXK4NbvmBTT7/J3J/nXg0gDiAIWGr8fgf439Yy
	 HGNAaTNndU8MNPx6rcNPKVeFog+iY2cr4RXE4cBF+Ej5yOsv+giy5cxzdNDThXmUBE
	 +qAAc+RAi4xcw==
Message-ID: <sashiko-outbox-248729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU
 interrupt
To: "Daniel Drake" <ddrake@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
Date: Thu, 03 Dec 2026 22:08:06 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dp
YzogbWlzc2luZyBGaXhlcyB0cmFpbGVyIG9uIFNNMSBOUFUgaW50ZXJydXB0CiAgYnVnIGZpeAot
LQoKY29tbWl0IDM0MzI4ZDM0NDVlN2EzZDIzNzJmMWE3YmRhYzYzNDM0Yjg1ZTRiOWMKQXV0aG9y
OiBEYW5pZWwgRHJha2UgPGRkcmFrZUBiYXlsaWJyZS5jb20+Cgo+IGFybTY0OiBkdHM6IGFtbG9n
aWM6IG1lc29uLXNtMTogRml4IHRoZSBOUFUgaW50ZXJydXB0Cj4KPiBPbiBTTTEgdGhlIE5QVSBp
bnRlcnJ1cHQgaXMgU1BJIDE4NiwgYXMgY29uZmlybWVkIGluIHRoZSBLaGFkYXMgVklNM0wKPiB2
ZW5kb3IgZGV2aWNlIHRyZWUgKG1lc29uc20xLmR0c2kgaW4ga2hhZGFzLXZpbXMtNS4xNS55KS4K
Pgo+IE92ZXJyaWRlIHRoZSBpbnRlcnJ1cHRzIHByb3BlcnR5IGFjY29yZGluZ2x5LiBUaGlzIGZp
eGVzIGludGVycnVwdHMgb24KPiB0aGUgU00xIE5QVSBhbmQgYWxsb3dzIE5QVSBqb2JzIHRvIHJ1
biB0byBjb21wbGV0aW9uIG9uIEtoYWRhcyBWSU0zTC4KPgo+IFNpZ25lZC1vZmYtYnk6IERhbmll
bCBEcmFrZSA8ZGRyYWtlQGJheWxpYnJlLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVz
IHRoZSBTTTEgJm5wdSBub2RlIGluaGVyaXRpbmcgdGhlIEcxMkIvQTMxMUQgaW50ZXJydXB0CihH
SUMgU1BJIDE0NykgZnJvbSBtZXNvbi1nMTItY29tbW9uLmR0c2kuICBTaG91bGQgdGhpcyBpbmNs
dWRlOgoKICBGaXhlczogMThiNTQyZTU0NGQzICgiYXJtNjQ6IGR0czogQWRkIERUIG5vZGUgZm9y
IHRoZSBWSVBOYW5vLVFJIG9uIHRoZSBBMzExRCIpCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzLXZpbTNsLW5wdS1kdHMtdjEt
MC02NjA3MGQ3ZmY4M2VAYmF5bGlicmUuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

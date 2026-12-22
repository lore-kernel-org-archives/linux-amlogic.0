Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A10606A333
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 22:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NALRcgxv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6xo3PRu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F2EX7aySwrRjIczXybxgc8FniIPrlWb5maUdYksY7ac=; b=NALRcgxv5yzJ+WYhY3mH1H8VYu
	mh1iPAPlwTv0vW4qCmZJGhiicywf8RTRCas8WAeIBLNTwWS6ux60JJ0fAX7KAHrf1+2VhEOeqEvzI
	dEjcLVUmQM/uulSF//Fz64Qqdq3atbf/EXlDBpRoZDvF5frwX/y7oae6v9UP+aKkR3A0CLa48uaaF
	jsYpYxE80UFwFE65tlMUnZMAOxpPpO/miJuCpKCZIaBf9s4J1C59XJcB/XZZUaMVsHpTcoQ15K4di
	2Sxj0P6StPBtR65wroZIeU8Kg08TnM8Gzg1cj9QxoEQYP5xLZ3t+xcBuDOzlQXMu4QSAUywZSTqRU
	j7R13X4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8Wv-0000000BkA6-0id1;
	Tue, 22 Dec 2026 22:40:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8Wq-0000000Bk8G-2bVH
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 22:40:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6295F41A88;
	Tue, 22 Dec 2026 22:40:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E511F000D9;
	Tue, 22 Dec 2026 22:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979220;
	bh=1Mj9oL9u4YBamK4h/XYGVtcO8ZMY+l4kdwWx2wOxEaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6xo3PRufuteIrGrxT0xFfkeTpHceAqih9eIE42cRQnvszu/b27h/glEJS+GPJxo6
	 KnvQFx5wVCFAyBKMZjS1bxcn1wkbxyIvXXHuFwpG2siBudKQ0pY7GS1Y8WwgNreunj
	 uXasXHzxU69fSRQPCnC05NJnUgaqMWZ0aAWcbMtOWwoekU/AM/e0feUGT3SBIZaQAZ
	 66cmrMT8ST92BCn5ctb9hTC/HcWR3UDikEwExNj/iL7bt3hc3siJPjeTcL27w9gsjA
	 EgClxIuRLM7mVXuoPlAh+xnB1t97aMG1bL+pkvJ324gbROj9k5p191d/69WfGvXh2z
	 xgouzjcwwBXxg==
Message-ID: <sashiko-outbox-285114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 5/7] arm64: dts: amlogic: g12: add VPU clocks
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml-drm-to-ccf-v1-5-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
 <20261222-aml-drm-to-ccf-v1-5-da0a6effd5ab@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:40:19 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGFybTY0OiBkdHM6IGFtbG9n
aWM6IHZwdSBDTEtJRF9WQ0xLMl9TRUwgcGFyZW50IGNvbmZsaWN0cyB3aXRoCiAgbWlwaV9kc2kK
LS0KCmNvbW1pdCA4ODBmYjg3MmM2NTU2YWQ0MDQ5N2FlZWRlNGEzMWUzOThiZmU5MjE0CkF1dGhv
cjogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+Cgphcm02NDogZHRz
OiBhbWxvZ2ljOiBnMTI6IGFkZCBWUFUgY2xvY2tzCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSB2aWRl
byBjbG9ja3MgYW5kIGRlZmF1bHQgY2xvY2sgcGFyZW50IGFzc2lnbm1lbnRzIHRvCnRoZSBWUFUg
bm9kZSBpbiBtZXNvbi1nMTItY29tbW9uLmR0c2kgZm9yIEcxMkEsIEcxMkIgYW5kIFNNMSBTb0Nz
LgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWcxMi1j
b21tb24uZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9u
LmR0c2kKPiBpbmRleCAzMTM1NTY2ZGY4ODAzLi5hZDZiYjVkOWUwNTIyIDEwMDY0NAo+IC0tLSBh
L2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9uLmR0c2kKPiArKysg
Yi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZzEyLWNvbW1vbi5kdHNpCj4gQEAg
LTIxNzIsNiArMjE3MiwzMCBAQCB2cHU6IHZwdUBmZjkwMDAwMCB7ClsgLi4uIF0KPiArCQkJYXNz
aWduZWQtY2xvY2tzID0gPCZjbGtjIENMS0lEX1ZDTEtfU0VMPiwgPCZjbGtjIENMS0lEX1ZDTEsy
X1NFTD4sCj4gKwkJCQkJICA8JmNsa2MgQ0xLSURfQ1RTX1ZEQUNfU0VMPjsKPiArCQkJYXNzaWdu
ZWQtY2xvY2stcGFyZW50cyA9IDwmY2xrYyBDTEtJRF9WSURfUExMPiwgPCZjbGtjIENMS0lEX1ZJ
RF9QTEw+LAo+ICsJCQkJCQkgPCZjbGtjIENMS0lEX1ZDTEsyX0RJVjE+OwoKW1NldmVyaXR5OiBI
aWdoXQpEb2VzIGFzc2lnbmluZyBDTEtJRF9WQ0xLMl9TRUwgdG8gQ0xLSURfVklEX1BMTCBoZXJl
IGNvbmZsaWN0IHdpdGggdGhlCm1pcGlfZHNpIChkc2lANzAwMCkgbm9kZSBpbiB0aGUgc2FtZSBm
aWxlLCB3aGljaCBhc3NpZ25zIENMS0lEX1ZDTEsyX1NFTAp0byBDTEtJRF9HUDBfUExMPwoKcGxh
dGZvcm1fcHJvYmUoKSBydW5zIG9mX2Nsa19zZXRfZGVmYXVsdHMoKSBvbiBldmVyeSBwcm9iZSBh
bmQgZGVmZXJyZWQKcHJvYmUgcmV0cnksIHNvIHdoaWNoZXZlciBvZiB2cHUgb3IgbWlwaV9kc2kg
cHJvYmVzIGxhc3Qgb3ZlcndyaXRlcwpDTEtJRF9WQ0xLMl9TRUwuICBPbiBEU0kgYm9hcmRzIGxp
a2UgbWVzb24tZzEyYi1iYW5hbmFwaS1jbTQtbW50LXJlZm9ybTIuZHRzLAp2cHUgY2FuIGRlZmVy
IHVudGlsIGFmdGVyIG1pcGlfZHNpIGhhcyBwcm9iZWQgYW5kIGVuYWJsZWQgcHhfY2xrLgoKQmVj
YXVzZSBnMTJhX3ZjbGsyX3NlbCBzZXRzIENMS19TRVRfUkFURV9OT19SRVBBUkVOVCBhbmQgb21p
dHMKQ0xLX1NFVF9QQVJFTlRfR0FURSwgdnB1IHByb2JpbmcgbGFzdCByZXBhcmVudHMgdGhlIGFj
dGl2ZSBtdXggdG8KQ0xLSURfVklEX1BMTC4gIGR3X21pcGlfZHNpX3BoeV9pbml0KCkgbGF0ZXIg
Y2FsbHMgY2xrX3NldF9yYXRlKCkgb24KcHhfY2xrIHdpdGhvdXQgcmVwYXJlbnRpbmcgaXQgYmFj
aywgYnJlYWtpbmcgTUlQSS1EU0kgb3V0cHV0LgoKQ29udmVyc2VseSwgaWYgbWlwaV9kc2kgcHJv
YmVzIGxhc3QsIG1lc29uX3ZlbmNpX2N2YnNfY2xvY2tfY29uZmlnKCkgZG9lcwpub3QgcmVwYXJl
bnQgdmNsazJfc2VsIGJhY2sgdG8gdmlkX3BsbCwgYnJlYWtpbmcgQ1ZCUyBjbG9ja2luZy4gIFNo
b3VsZAp2Y2xrMl9zZWwgYmUgcmVwYXJlbnRlZCBhdCBydW50aW1lIGJ5IHRoZSBhY3RpdmUgZGlz
cGxheSBwaXBlbGluZSBpbnN0ZWFkPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMi1hbWwtZHJtLXRvLWNjZi12MS0wLWRhMGE2
ZWZmZDVhYkBhbGllbC5mcj9wYXJ0PTUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK

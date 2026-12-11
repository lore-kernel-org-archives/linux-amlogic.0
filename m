Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E47A606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z7FEBfA2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+FNj8km
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LAVmCgpa+xlAdW/lXXVzbFdHdpl0cBm+HcpYhgEe92o=; b=Z7FEBfA2bcaZntw5LOs8vRAGFZ
	zrdiuzk8gXRxZKMepavuy08WvJ85NEGLFQG0ZXQAaSAp0HVzFszTpzT4K/fGtNOHXyv/DKgiJil4f
	Y0FwdG/AKsQasqYAIuWuoCedtBKkoynw2SSlRE7ofs2vD1CbEPJLjSKtATgFvLBkEe4T5HMbv56Z/
	7M8z6bwGH7vIP0x7SgYXhKhMwI8bgLr9sQLgTWJK+EZKvY3mnHjTBvxPHo4+XNqsVsat0C0eQ28Tu
	eJ2gh2S1DNgG/1kvTA7Emf7scIr7iBGOYaGz5Y8zylT82aMCjruujgkw0LbhGCL2/a6zVLJM/jtg1
	QzhjCKnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvor-000000002EW-3sY9;
	Fri, 11 Dec 2026 08:17:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvoq-000000002EQ-10Fs
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:17:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7EB5361D63;
	Fri, 11 Dec 2026 08:17:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1D61F0092B;
	Fri, 11 Dec 2026 08:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977051;
	bh=7dLWdn8crRNdovTiYoYu9h9yz9EdtwJ26+XrFgaHEHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+FNj8km3HGvpbS9xxboG5o1TEmQaLKM+By0h2kr1BacMUgCVseQ3kM4zMjBr3Haz
	 tfPqF0i0F0QS9JslL7J2UTrv6ggrECXvGIhzIUBpl/AKBkTQmCXB3XDKHQ2fb4tqG3
	 rJN8cXYB1eiChQ116xTpXaFDTTvZP0HA1jFVmSK6iTAZWMGGX8Dyi1gcxOywXVA0im
	 /EMwwaC+YL0fCP08/Y31vEGKcc0APSVmZ8uVTeDFZOft1wfbVY7r6d9e3CbdVojebZ
	 Z4lBvHGBmHOUd++aHLdW66qawF/vzHkT0NFjnyyk12TJnuOtT37UW9FoXaEnRcEL+e
	 +jU7Q3RYaRTLA==
Message-ID: <sashiko-outbox-262871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] arm64: dts: amlogic: Add Amlogic S4 Audio
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-audio_drvier-v11-1-68ab40a96691@amlogic.com>
References: <20261211-audio_drvier-v11-1-68ab40a96691@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:17:30 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogcG9zc2libGUgd3JvbmcgVERNSU4gbG9vcGJhY2sgbXV4CiAgaW5kaWNlcyBvbiBBUTIy
MgotLQoKY29tbWl0IDQ4MmJkY2VlYmU1ZmZhYWY3NjI3NmVjOThkY2QzMzk4OGRlNTY5NTgKQXV0
aG9yOiBKaWViaW5nIENoZW4gPGppZWJpbmcuY2hlbkBhbWxvZ2ljLmNvbT4KCmFybTY0OiBkdHM6
IGFtbG9naWM6IEFkZCBBbWxvZ2ljIFM0IEF1ZGlvCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBhdWRp
byBkZXZpY2Ugbm9kZXMgZm9yIHRoZSBBbWxvZ2ljIFM0IFNvQyBhbmQgZW5hYmxlcwpiYXNpYyBh
dWRpbyBzdXBwb3J0IG9uIHRoZSBBbWxvZ2ljIEFRMjIyIGJvYXJkLgoKPiBkaWZmIC0tZ2l0IGEv
YXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LXM4MDV4Mi1hcTIyMi5kdHMgYi9h
cmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQtczgwNXgyLWFxMjIyLmR0cwo+IGlu
ZGV4IDBhM2Y4MWVhMGZiMGEuLjkwODY5NTRkNjRmNWMgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02
NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LXM4MDV4Mi1hcTIyMi5kdHMKPiArKysgYi9hcmNo
L2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQtczgwNXgyLWFxMjIyLmR0cwpbIC4uLiBd
Cj4gQEAgLTEyOSw2ICsxNDAsMTQxIEBAIHZkZGNwdTogcmVndWxhdG9yLXZkZGNwdSB7ClsgLi4u
IF0KPiArCXNvdW5kIHsKPiArCQljb21wYXRpYmxlID0gImFtbG9naWMsYXhnLXNvdW5kLWNhcmQi
OwpbIC4uLiBdCj4gKwkJYXVkaW8tcm91dGluZyA9ICJURE1PVVRfQSBJTiAwIiwgIkZSRERSX0Eg
T1VUIDAiLApbIC4uLiBdCj4gKwkJCQkiVERNSU5fQSBJTiAwIiwgIlRETV9BIENhcHR1cmUiLAo+
ICsJCQkJIlRETUlOX0EgSU4gMSIsICJURE1fQiBDYXB0dXJlIiwKPiArCQkJCSJURE1JTl9BIElO
IDMiLCAiVERNX0EgTG9vcGJhY2siLAo+ICsJCQkJIlRETUlOX0EgSU4gNCIsICJURE1fQiBMb29w
YmFjayIsCj4gKwkJCQkiVERNSU5fQiBJTiAwIiwgIlRETV9BIENhcHR1cmUiLAo+ICsJCQkJIlRE
TUlOX0IgSU4gMSIsICJURE1fQiBDYXB0dXJlIiwKPiArCQkJCSJURE1JTl9CIElOIDMiLCAiVERN
X0EgTG9vcGJhY2siLAo+ICsJCQkJIlRETUlOX0IgSU4gNCIsICJURE1fQiBMb29wYmFjayIsCj4g
KwkJCQkiVERNSU5fQyBJTiAwIiwgIlRETV9BIENhcHR1cmUiLAo+ICsJCQkJIlRETUlOX0MgSU4g
MSIsICJURE1fQiBDYXB0dXJlIiwKPiArCQkJCSJURE1JTl9DIElOIDMiLCAiVERNX0EgTG9vcGJh
Y2siLAo+ICsJCQkJIlRETUlOX0MgSU4gNCIsICJURE1fQiBMb29wYmFjayIsCgpbU2V2ZXJpdHk6
IE1lZGl1bV0KU2hvdWxkIHRoZSBURE1fQSBhbmQgVERNX0IgTG9vcGJhY2sgcm91dGVzIG9uIFRE
TUlOX0EsIFRETUlOX0IsIGFuZCBURE1JTl9DCnVzZSBJTiAxMyBhbmQgSU4gMTQgaW5zdGVhZCBv
ZiBJTiAzIGFuZCBJTiA0PwoKSW4gbWVzb24tczQuZHRzaSB0aGUgVERNSU4gbm9kZXMgdXNlIGNv
bXBhdGlibGUgPSAiYW1sb2dpYyxzbTEtdGRtaW4iLiAgT24KU00xLCB0aGUgVERNSU4gbG9vcGJh
Y2sgbXV4IGlucHV0cyBtb3ZlZCBmcm9tIElOIDMvNCB0byBJTiAxMy8xNCwgYXMgc2VlbiBpbgo0
M2ZmYjUyODYyYzYgKCJhcm02NDogZHRzOiBtZXNvbjogdmltMzogZW5hYmxlIGhkbWkgYXVkaW8g
bG9vcGJhY2siKS4KClNpbmNlIGF4Zy10ZG1pbiBtYXBzIElOIDAuLjE1IGRpcmVjdGx5IHRvIHRo
ZSBURE1JTl9DVFJMIHNlbGVjdG9yIHdpdGhvdXQKcGVyLVNvQyByZW1hcHBpbmcsIHVzaW5nIEcx
MkEncyBJTiAzIGFuZCBJTiA0IHdpbGwgc2VsZWN0IHRoZSB3cm9uZyBoYXJkd2FyZQppbnB1dCBh
bmQgYnJlYWsgaW50ZXJuYWwgVERNIGxvb3BiYWNrIGNhcHR1cmUgaWYgUzQgc2hhcmVzIFNNMSdz
IG11eCB3aXJpbmcuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjExLWF1ZGlvX2Rydmllci12MTEtMS02OGFiNDBhOTY2OTFAYW1s
b2dpYy5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==

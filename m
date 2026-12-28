Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30052606A685
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 13:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lcGX2F5c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldA7KMPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CTfB6Xv0/3UmabcrFFrMqXbOXNVLcztE1kWpjyoCypM=; b=lcGX2F5cO0WBGcz/O0jsVUZcW4
	z3lTX/lVQmV9fC7xVCXxRYpAD2Lv75ulWbtgCMW7eqjuw1htfGifRiVX2Dfx9zFzF9HJwTAOulPSZ
	QOegNlOuEjcTyW+hwtg0V/wWc1RID+7eg8diUYkXyfr2V7V5NvJOb5xuQ1MNUVfF2GJFCh2aKahMe
	VBo0chSHnFbHmD4yiy33HBCE1A1tf6TAx5ZcAu1bvQEzfKvUWFYCLsjRLuVj3GF83AKCqKIoU7Ptn
	fy+FpTs1b/cdtcF9VURLZejCPWjw9DTR8Kh3H84UNr6imkIcGGy009dtBN6CF/7kMODheo2oqSUTc
	UPEuEZyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAMO-00000002H2r-0Lzm;
	Mon, 28 Dec 2026 13:01:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAMN-00000002H2P-0JlI
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 13:01:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3549660606;
	Mon, 28 Dec 2026 13:01:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37D41F000E4;
	Mon, 28 Dec 2026 13:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462913;
	bh=v415bq8HLGXop4wRhra+24BFgexOvvt6Bzaq7/Gd35s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ldA7KMPZ0yGI3eIL0e0YQ1mOQCB+ykSneDqu8JCdkBT0rwNgFE+SIampJ/eqxHf+K
	 X/zUVEerdIRpGB5ObHqTxPJJ1S9yfWFNxzJ2ENWx1nnwKonKT5+pPnlJWQjZe+hjC7
	 wBn7Kw2FwyPOZGeLYQf7igLE5o+b43QcFlyYMrtqAJdsd3Z4gwj7F1I+Lwm45Dhwr4
	 v6Yfmub4Vp+wfPFMzkIAnEJuHw4UmbxXsURZ1JW3qA1MUFutYMz12R6Vb7T8SDj+Se
	 nZ95hANNNFdYzqIxSMqXWzh3Theg3OE4Dns7qKlnh1Ymb5cA5I84iwqaK9Q+USv+Vj
	 waUuzgp4inCLQ==
Message-ID: <sashiko-outbox-290411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: arm: amlogic: add Magicsee C400
 Plus bindings
To: Josema <jomadeto@gmail.com>, linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <20261228125837.897791-2-jomadeto@gmail.com>
References: <20261228125837.897791-1-jomadeto@gmail.com>
 <20261228125837.897791-2-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 13:01:53 +0000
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGFybTog
YW1sb2dpYzogcmVkdW5kYW50IHdvcmQgYmluZGluZ3MgaW4gY29tbWl0CiAgc3ViamVjdAotLQoK
Y29tbWl0IDZmNDc4MGM3NjI0MzBkMWYxNmEwZWY1YjBlY2NkZTU5NDM3YTQ1NzQKQXV0aG9yOiBK
b3NlbWEgPGpvbWFkZXRvQGdtYWlsLmNvbT4KCmR0LWJpbmRpbmdzOiBhcm06IGFtbG9naWM6IGFk
ZCBNYWdpY3NlZSBDNDAwIFBsdXMgYmluZGluZ3MKClRoaXMgY29tbWl0IGFkZHMgdGhlIG1hZ2lj
c2VlLGM0MDAtcGx1cyBib2FyZCBjb21wYXRpYmxlIHRvIHRoZSBBbWxvZ2ljCk1lc29uIEdYTSBT
OTEyIGxpc3QgaW4gdGhlIEFtbG9naWMgRFQgYmluZGluZ3MuCgo+IGR0LWJpbmRpbmdzOiBhcm06
IGFtbG9naWM6IGFkZCBNYWdpY3NlZSBDNDAwIFBsdXMgYmluZGluZ3MKCltTZXZlcml0eTogTG93
XQpUaGUgZHQtYmluZGluZ3M6IHByZWZpeCBhbHJlYWR5IHN0YXRlcyB0aGF0IHRoaXMgcGF0Y2gg
bW9kaWZpZXMgYmluZGluZ3MsCnNvIHRoZSB0cmFpbGluZyAiYmluZGluZ3MiIGluIHRoZSBzdWJq
ZWN0IGlzIHJlZHVuZGFudC4gIENvdWxkIGl0IGJlCmRyb3BwZWQsIGUuZy4gImR0LWJpbmRpbmdz
OiBhcm06IGFtbG9naWM6IGFkZCBNYWdpY3NlZSBDNDAwIFBsdXMiPwoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyODEyNTgzNy44
OTc3OTEtMS1qb21hZGV0b0BnbWFpbC5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE3F606A320
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ekztPZzG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRNvoGYl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SGqZocrIK0jqxZjMqjM7QGZTLh9MtSTshIC4CXvQGdk=; b=ekztPZzGvT1+jLpCojtJEDvVyl
	nbTnTtK0n3udOc4hkUBshzlB7abouMAdMuvtl9IvA/F+pVqXyTUfixVh8cQVxpC2dvYHlc5IgWDzj
	/UpMLSfz/Ito7UlKnkOz0ylYu/7lM5pIoCGaUAsKUPIEz7CZyxzygSv0PtGNNVVzZu6nUY+Fu7id3
	1swmWeEhVRPaxKnemG67ecOBCfwSCtGKk4T+y1hDBeZopnC4nP2LfRlqN/Lc0dnUJdt+e73CpYSxA
	vwkMPT6pRBJH84uCG1KqcXhFlFW7ob5TP2WAqfaAFBPnveC2/tPy9MAvGtXn7vUV8N8u3UhPPqDq0
	wJf8sBjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlnO-0000000DGxy-2gtN;
	Wed, 16 Dec 2026 09:59:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlms-0000000DGOb-36zd
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 09:59:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC8B3626A4;
	Wed, 16 Dec 2026 09:59:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7385C1F00936;
	Wed, 16 Dec 2026 09:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415145;
	bh=fR3bsZpfSB94jSWpvdWQEfqGjsqmlMwnqPHl52pGSsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRNvoGYlOpUaCf2GU375Z2SsUjWSxckEApmqILFOVYrfmcYLI9v4/e22tAsSDoRUz
	 eiY+Y9MCtxpDVHanxNTMD5X/YRZMGGntrLMCtrHVD/KkNiw9jAzONlQj3FCT6awMoi
	 544b6AijTKaHkVFq1qRgP4kHSkY7OJIi3SMgYZGBpb9DwjXoyzghmVKdBNNZyBhmAh
	 LcL+kTHh+8ze0U9y+jzQOwuGIoarBk0b1zjqD7HJN9CDUPXCymQy5iNoHuNICOdOux
	 Y5DNXeMz0apL+Tk9x0m/7qBQ1UtwhmnhRWksYRI5vQs21xHM8+EEP6gPy6IiE8a8UN
	 B0y8xLrIEVb9Q==
Message-ID: <sashiko-outbox-272686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded
 handler
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216094840.149097-1-shanshanzhang711@gmail.com>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 09:59:05 +0000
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbW1jOiBjb21taXQgbWVzc2Fn
ZSBmYWxzZWx5IGNsYWltcyB0byBkcm9wIHJhdy1zcGlubG9jayByZWdtYXAKICBjb25maWcKLS0K
CmNvbW1pdCAwODljOTNiZTI1ODZlOTU1ZTA4ZmUyMmU0OTJmMDg5MDBkZmEzOTMzCkF1dGhvcjog
U2hhblNoYW5aaGFuZyA8c2hhbnNoYW56aGFuZzcxMUBnbWFpbC5jb20+CgptbWM6IG1lc29uLW14
LXNkaGM6IE1vdmUgSVJRIGhhbmRsaW5nIHRvIHRocmVhZGVkIGhhbmRsZXIKClRoaXMgY29tbWl0
IG1lcmdlcyBtZXNvbl9teF9zZGhjX2lycSgpIGludG8gbWVzb25fbXhfc2RoY19pcnFfdGhyZWFk
KCkgYW5kCnJlcXVlc3RzIHRoZSBJUlEgd2l0aCBhIE5VTEwgcHJpbWFyeSBoYW5kbGVyIHNvIGFs
bCByZWdtYXAgYWNjZXNzZXMgcnVuIGluCnRocmVhZGVkIElSUSBjb250ZXh0IHdoZXJlIHNsZWVw
aW5nIGxvY2tzIGFyZSBhbGxvd2VkIG9uIFBSRUVNUFRfUlQuCgpMaW5rOiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9hbGwvMjAyNjEyMTAwNzAyMDcuMzY3NDc1LTEtc2hhbnNoYW56aGFuZzcxMUBn
bWFpbC5jb20vCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9DQUZCaW5DQUh6cWRr
YkxIWEJfOER6Q19XZmVheXBuNjh1el89cGNaa3laMnZORndVTlFAbWFpbC5nbWFpbC5jb20vCgo+
IERyb3AgdGhlIHJhdy1zcGlubG9jayByZWdtYXAgY29uZmlndXJhdGlvbiBpbnRyb2R1Y2VkIGVh
cmxpZXI6IHdpdGggYWxsCj4gcmVnbWFwIGFjY2Vzc2VzIGluIHRoZSB0aHJlYWRlZCBoYW5kbGVy
IHRoZSBnZW5lcmljIHNsZWVwaW5nIHJlZ21hcAo+IGxvY2sgaXMgc2FmZSwgYXMgcmVxdWVzdGVk
IGJ5IE1hcnRpbiBCbHVtZW5zdGluZ2wuCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgcGFy
YWdyYXBoIGJlIGRyb3BwZWQgZnJvbSB0aGUgY29tbWl0IG1lc3NhZ2U/CgptZXNvbl9teF9zZGhj
X3JlZ21hcF9jb25maWcgaW4gZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1teC1zZGhjLW1tYy5jIG5l
dmVyCnNldCB1c2VfcmF3X3NwaW5sb2NrIGFuZCBpcyB1bmNoYW5nZWQgYnkgdGhpcyBwYXRjaC4g
IFRoaXMgbG9va3MgbGlrZSBhCmNoYW5nZWxvZyBub3RlIGZyb20gdjIgdG8gdjMgcmF0aGVyIHRo
YW4gYSBjaGFuZ2UgYWdhaW5zdCB0aGUgdHJlZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTYwOTQ4NDAuMTQ5MDk3LTEtc2hh
bnNoYW56aGFuZzcxMUBnbWFpbC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1h
bWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

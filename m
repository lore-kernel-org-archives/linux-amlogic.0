Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9F2606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qjgr/zbU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJdb349h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9nhuUt3lIN0Y0oDuL09BpXEAYNsI/cWkeatKutPvwx0=; b=qjgr/zbUSldKWQz5REwOhW6j05
	Upqop55P1Ri77cnVHy4xZAO3Q+E2dnFbsZvY7EfGQCaY369e6lFjEdr3jQSBSIinB/db9bRwf5DiW
	A/AboZQuJYagm12aSe1lFKFIyVPVPsV3K7rCD6S5tlAM7vXJc2m0PXtr7tygPRqTvZ4KWUOoIYPPs
	C0BnvxUaVXx2oyKX246zJ0PcV+gf+r1q1YY4J9MgytDywNvAFvw1XiAl8ni4TqQiXoBkpSBjDrc4h
	JEmtwHSTAcRI2RKF9pZRPwjISIeF183pQ6ICxUDS7o4ToAYv2mv7Pt9c6vbzb/qdNDm6hGpwPvk98
	MLBT5C8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJL-0000000BlFU-41yJ;
	Tue, 15 Dec 2026 22:47:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJK-0000000BlEN-1kJr
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:47:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E84E743B34;
	Tue, 15 Dec 2026 22:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0D31F01565;
	Tue, 15 Dec 2026 22:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374873;
	bh=mVDTXjqEnwl92L4WGxUmt6rMksSSVwOOYTWH48NfQSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MJdb349hChErKBivcDWx+zcmrNFgCNIYYjpAPI4GPKbcF4eAFri8HoH/WpORFnAcJ
	 lWxOwR3ko8Bhnvni9ZXkejc+QLl7sKe/RTuZwH1pr0zagID74Q2yfW/9buU+t6wrV6
	 WIN2NWSN1dCLiGlzbFADDpSnDKGRMkXRpLPRGRkSnhrIMIWxiW4YdpNDdrdwHyY3uF
	 /RAD6uxEW0Edc3g1lwed7lyw7zsELN/1bKZqMoR7JfT4WX2yVaulSbVlOC+C8rJ6d6
	 LQyoOEqaDP/zgyJuOcKSIuCFUCAtmNuseKV8Y0ILcRdts/LFd7RVlkq8UMyQDJOd/k
	 pVIAvZjNdI8HA==
Message-ID: <sashiko-outbox-271539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pmdomain: amlogic: fix the parent of the T7 Mali
 shader core domains
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224233.292859-2-tanure@linux.com>
References: <20261215224233.292859-1-tanure@linux.com>
 <20261215224233.292859-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:47:53 +0000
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcG1kb21haW46IGFtbG9naWM6
IGNvbW1pdCBtZXNzYWdlIGNpdGVzIG5vbi1leGlzdGVudCBUNyBNYWxpIERUCiAgbm9kZQotLQoK
Y29tbWl0IDg1ZjUyMjg3MGMxOGFmNmEzNTk1ZmRhNjVhODU5NzU2MmMxMmEwYjQKQXV0aG9yOiBM
dWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+CgpwbWRvbWFpbjogYW1sb2dpYzogZml4IHRo
ZSBwYXJlbnQgb2YgdGhlIFQ3IE1hbGkgc2hhZGVyIGNvcmUgZG9tYWlucwoKVGhpcyBjb21taXQg
Y2hhbmdlcyB0aGUgcGFyZW50IHBvd2VyIGRvbWFpbiBvZiB0aGUgZm91ciBBbWxvZ2ljIFQ3IE1h
bGkKc2hhZGVyIGNvcmUgZG9tYWlucyBmcm9tIFBXUkNfVDdfTk5BX1RPUF9JRCB0byBQV1JDX1Q3
X01BTElfVE9QX0lELgoKPiBObyBkZXZpY2UgdHJlZSBub2RlIHVzZXMgdGhlc2UgZG9tYWlucyB5
ZXQ6IHRoZSBNYWxpIG5vZGUgb25seSB1c2VzCj4gdGhlIE1hbGkgdG9wIGRvbWFpbi4KCltTZXZl
cml0eTogTG93XQpJcyB0aGlzIGFjY3VyYXRlIGFib3V0IGFuIGluLXRyZWUgVDcgTWFsaSBkZXZp
Y2UgdHJlZSBub2RlPwoKVGhlcmUgZG9lcyBub3QgYXBwZWFyIHRvIGJlIGEgTWFsaSBHUFUgbm9k
ZSBpbiB0aGUgQW1sb2dpYyBUNyBkZXZpY2UgdHJlZQpmaWxlcyB5ZXQuICBJbiBhcmNoL2FybTY0
L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10Ny5kdHNpLCB0aGUgb25seSBub2RlCnJlZmVyZW5j
aW5nIFBXUkNfVDdfTUFMSV9UT1BfSUQgaXMgZ3B1X3RzZW5zb3IuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE1MjI0MjMzLjI5
Mjg1OS0xLXRhbnVyZUBsaW51eC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1h
bWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01408606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 07:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lPZ8BJvk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Dc9rFxbu;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DObOP/DI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kN2munEKVrdUsj+Hw3Gu32t9LNo97wjf5sg/OW69soU=; b=lPZ8BJvktFfQ9s+nmA47QCptkQ
	NlcGynpfF0ORgaQWRy6NEd3wtNmXzOr0vubXDGfW05YZDfIWOxqsSoIF5pO4b2SuskJr6WchOdV4p
	ggGk0eMG/28nR/dLii9d/trm05efB+dIPe1ls15h6TZfdPNUm13wggR5vCrO63C6GW8VpJcJDY/oa
	1ArIntjeJV0eSHR8lx3sFFBWFaM0CHq8d1uLu8+AVNInnco0A1gPq/9W2jYcevp5YrOflY1fzk5vS
	pvF7j4YQoqfs/muXiPUWLlgV6oiMlf4MifPYRIEtjFuolQO7N1VVpjCPLzqTdBU8LvH3+TOQx3tyg
	74yCtGAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSPp-00000001TSh-2eQ1;
	Fri, 18 Dec 2026 07:30:10 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSPA-00000001TPF-1YKx;
	Fri, 18 Dec 2026 07:29:55 +0000
Date: Fri, 18 Dec 2026 08:29:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797578965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=Dc9rFxbukN3EFsYltjbTFqCMtOIqbR6VCZJhfaU47JW29V+nITnqxBiPTwEFaxo9SrgMYv
	C2YS4oZ3917l8aBYHG59NfsszeBFCaeNFUC7iFJRSRRKZbSSkIh7eZW96CER1CinERdmge
	O7iTpd8DxfUm75XUsA4CGRnC137zLYQgVkxKkZwePl5onwYkYorQNp+6HQDvzvnazhfeUp
	k/33bR/OYIWz31X5QvWxN/RM3wCjN4zsFh9h+ssrVDePgIPd74BPpLC4dsV+OUcYaqdbEQ
	4mabV7MHYgX7bnjN2auWqPu4AzLWrrJXsHngYd+9CCuMjIyxP01+LF7bwQLFQg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797578965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=DObOP/DIN9vL7ADyXcxHLFUc12OT79TD/7scMt3fyK+z45PAUBy7m5sSoRerF/TfmK1wVP
	WPdKyPjaguoi8iBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
	martin.blumenstingl@googlemail.com, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, jbrunet@baylibre.com,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Message-ID: <20261218072923.kODyqLs7@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
 <20261216095906.F5Gj0r-y@linutronix.de>
 <20261218015817.473074-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218015817.473074-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_232929_064437_59973EF8 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0xOCAwOTo1ODoxNyBbKzA4MDBdLCBTaGFuU2hhblpoYW5nIHdyb3RlOgo+IEhp
IFNlYmFzdGlhbiwKSGksCgrigKYKPiAKPiBXaGlsZSBkb2luZyB0aGF0LCBJIG5vdGljZWQgYSBw
b3NzaWJsZSByYWNlIGluIHRoZSBleGlzdGluZyBkcml2ZXIuCj4gVGhlIElSUSB0aHJlYWQgc2F2
ZXMgaG9zdC0+Y21kIGJlZm9yZSBjYWxsaW5nIHRpbWVyX2RlbGV0ZV9zeW5jKCkuCj4gSWYgdGhl
IHRpbWVvdXQgY2FsbGJhY2sgaXMgYWxyZWFkeSBydW5uaW5nLCBpdCBjYW4gY29tcGxldGUgdGhl
Cj4gcmVxdWVzdCB3aGlsZSB0aGUgSVJRIHRocmVhZCB3YWl0cy4gVGhlIHRocmVhZCB0aGVuIGdv
ZXMgb24gdG8gdXNlCj4gdGhlIHNhdmVkIGNtZCBwb2ludGVyLgoKUmlnaHQuIEJ1dCBpdCBkb2Vz
ICJzYXZlIiB0aGUgcG9pbnRlciwgaXQgInJlYWRzIiBpdC4KCj4gSSBjaGFuZ2VkIGJvdGggcGF0
aHMgdG8gdGFrZSBhbmQgY2xlYXIgaG9zdC0+Y21kIHVuZGVyIGlycV9sb2NrLgo+IE9ubHkgdGhl
IG9uZSB0aGF0IGdldHMgdGhlIGNvbW1hbmQgaGFuZGxlcyBpdC4gSSBhbHNvIGFybSB0aGUgdGlt
ZXIKPiBiZWZvcmUgcmVsZWFzaW5nIGlycV9sb2NrIHNvIGEgZmFzdCBjb21wbGV0aW9uIGNhbid0
IGNhbmNlbCB0aGUKPiB0aW1lciBiZWZvcmUgaXQncyBhcm1lZC4KPiAKPiBJJ20gcGxhbm5pbmcg
dG8gc2VuZCB0aGUgdGltZW91dCBmaXggZmlyc3QgYW5kIHRoZSBJUlEgaGFuZGxlcgo+IG1lcmdl
IGFzIGEgc2Vjb25kIHBhdGNoLiBEb2VzIHRoYXQgc3BsaXQgbWFrZSBzZW5zZSB0byB5b3U/CgpZ
ZXMuIFR3byBpc3N1ZXMsIHR3byBleHBsYW5hdGlvbnMsIHR3byBwYXRjaGVzLgoKPiBUaGFua3Ms
Cj4gU2hhblNoYW5aaGFuZwoKU2ViYXN0aWFuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxv
Z2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

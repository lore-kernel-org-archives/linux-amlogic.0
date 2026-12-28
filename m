Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E84C606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b9/61f8J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAR/HKZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4SWGS9ZiKiW3l4QMkkDq1aYUZuRMVQLK4IOYNYxI2G8=; b=b9/61f8Jx+QuTMarS5O8+P4Fds
	erFksthMs6L7ouyIuzIGaqaAC3zrYnenayTYzrmVS8Uz5PbzvWeIFOB+2lxYGPnO7CrvscMiVGJZF
	cSHRhpUzr9poGmCkFEHov1RxcGD6eckLRwb1CHbdZf+99jNyaNPwRU/6hoOka+u5kmLMtly+/C2wu
	F/ygXTozAdU1+5c7rY3hSJnTRwGapy1NnqaGD1dLFtPGDOfl+At55Ue33ZXM7E7ldMQAb0CgSXIYD
	8GRtC+ih0cFWXWYWt5djROEX8WRTx99Nxk4TI7GKWKnN/QCe9ENz7sjrKn5hZB43jNjCY0dUinCH9
	CmjQwd5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9p5-00000002CTb-1cMG;
	Mon, 28 Dec 2026 12:27:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9p3-00000002CTB-3gbW
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:27:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDF58601C8;
	Mon, 28 Dec 2026 12:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895F11F000D9;
	Mon, 28 Dec 2026 12:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460848;
	bh=nX7ZjC+gEhMMf4KRDsAF8jiFVRtnu/AaFUDIsS5xQxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eAR/HKZj+Kn1ZGtZgQkNpuvZq8QrQ/kf/eRA064coTBE/KMn2aaQ1ldK+hIX0LCfw
	 XoYyNXe0tpjrEY73K1TIe6YBHk+sxAZ7GWMVPp/PzapOTaX1biq5pupRCxxbQSI8Xs
	 m38ZaT+pJ4U1gRXvNNcR/oUSPoP7MvAVswq/9krdLAXq0XJgHq6uRC8D3MW2BIdJkW
	 j23FB09gJpd4GBacropQwDY+6A8vicUAsV6SpImdHtrieoEb/cb3XPphlRCmH5rp+2
	 UWvariHk10t8SgO+XoCWXfz5x1vIIjlfgoKyXQTGp8U6J4vrC777hAc3g2JRwhJ2H6
	 GGwxBgCOsxIQQ==
Message-ID: <sashiko-outbox-290372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
 bindings
To: Josema <jomadeto@gmail.com>, linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <20261228122433.895908-2-jomadeto@gmail.com>
References: <20261228122433.895908-1-jomadeto@gmail.com>
 <20261228122433.895908-2-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:27:28 +0000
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
YW1sb2dpYzogcmVkdW5kYW50IHdvcmQgYmluZGluZ3MgaW4gcGF0Y2gKICBzdWJqZWN0Ci0tCgpj
b21taXQgZGUwMmU5ZDNiY2ZkNDFmOTQ3NThkODgwYzE4OGVjYjU3MDk4ODVkYgpBdXRob3I6IEpv
c2VtYSA8am9tYWRldG9AZ21haWwuY29tPgoKZHQtYmluZGluZ3M6IGFybTogYW1sb2dpYzogYWRk
IE1hZ2ljc2VlIEM0MDAgUGx1cyBiaW5kaW5ncwoKVGhpcyBjb21taXQgYWRkcyB0aGUgbWFnaWNz
ZWUsYzQwMC1wbHVzIGJvYXJkIGNvbXBhdGlibGUgdG8gdGhlIEFtbG9naWMKTWVzb24gR1hNIFM5
MTIgYm9hcmQgYmluZGluZ3MuCgo+IGR0LWJpbmRpbmdzOiBhcm06IGFtbG9naWM6IGFkZCBNYWdp
Y3NlZSBDNDAwIFBsdXMgYmluZGluZ3MKCltTZXZlcml0eTogTG93XQpUaGUgZHQtYmluZGluZ3M6
IHByZWZpeCBhbHJlYWR5IGluZGljYXRlcyB0aGlzIGlzIGEgYmluZGluZyBjaGFuZ2UsIHNvIHRo
ZQp3b3JkICJiaW5kaW5ncyIgaW4gdGhlIHN1YmplY3QgaXMgcmVkdW5kYW50LiAgQ291bGQgdGhl
IHN1YmplY3QgYmUKc2hvcnRlbmVkIHRvICJkdC1iaW5kaW5nczogYXJtOiBhbWxvZ2ljOiBhZGQg
TWFnaWNzZWUgQzQwMCBQbHVzIj8KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjgxMjI0MzMuODk1OTA4LTEtam9tYWRldG9AZ21h
aWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtYW1sb2dpYwo=

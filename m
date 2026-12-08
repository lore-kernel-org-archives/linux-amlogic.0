Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AF3606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 06:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c41aulOR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoM+HQTb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A+u2EeJb+Pe2RnU4IY0luN3OqX1MJ7fo5azL/aPlK68=; b=c41aulORARKbpgRqG3hfoyJ4DI
	qJYjI7du7SIzB71VoPgW+1ZfZedotLn8Dj+DGtjWV9O85hgV0xWJI+djRTQDfRy+/Y/TdNKcKiCgw
	2l+xss5ZXa+r1uVieUQkycnk8L29jK2el6MV0rvxlvRz8JDB5TOSVz6icQh0/PEHpkEoeTUURT+n1
	RivNs6DMCDOH3BIPWyV5cFfMMgluJRgAVGAnrxcGdE8k1WCxgb5sXz0ISd5QFLvhJkSBjAoWamfdp
	Tq4ya6TdNvaei1Hav+wmP6kw54mZvgnjmGGsy1xmFSytftPmsOXrowXI5vokprU0Vw/IJSBNDIlGG
	NTXhZVfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap9S-00000008M4J-3QrE;
	Tue, 08 Dec 2026 06:58:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap9Q-00000008M49-394M
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 06:58:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 343BA61412;
	Tue,  8 Dec 2026 06:58:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C541F0092B;
	Tue,  8 Dec 2026 06:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713091;
	bh=r+0gBhnsRM2lSKnNjQJm9ol0jw1AMnkzrf//TKDfgtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HoM+HQTbb4XC2XwHhALn3I9KzozciqOwaHDQT9zBqvd3hEzqk9rB3oNoEFbqwztbE
	 YRz/mX3agClw3txbbsxAlgeaoprj/+QZXLLjRZMNuyGovTno2mr1CXnzwGq951/WbB
	 kpptZD3ycgDcmUO/NS+vqmp0ZXH1K0G9KhJyA4uyM2B0UwNu5aietlhc1q/15nBhXC
	 HMj2ld65uO7q5EuwlXqSPuYekvq0bKsbQaeu1Hwo6emH8VDQCMmsaUHITMkgbEBz4k
	 NmVOIvQQyfxYXJpTXKYLcvcfBC2xo9uLI2bJGan/UNP2Yc6iPCnLS/8POEMH7aEZWq
	 Y3xl3hH6jfVQA==
Message-ID: <sashiko-outbox-255898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
To: "zelong dong" <zelong.dong@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208064513.857997-2-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-2-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:58:11 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGZzbCxm
bGV4Y2FuOiBpbnRlcnJ1cHRzIGxpc3RlZCBiZWZvcmUgY2xvY2tzIGluIG5ldwogIGV4YW1wbGUK
LS0KCmNvbW1pdCAxM2VkYWYxMzdlZWI4OWRkNzA5NjI3MDRlMjVhMGFmZmMwNjJmOWQxCkF1dGhv
cjogWmVsb25nIERvbmcgPHplbG9uZy5kb25nQGFtbG9naWMuY29tPgoKZHQtYmluZGluZ3M6IG5l
dDogY2FuOiBmbGV4Y2FuOiBhZGQgYW1sb2dpYyBhOSBzdXBwb3J0CgpUaGlzIGNvbW1pdCBhZGRz
IHRoZSBhbWxvZ2ljLGE5LWZsZXhjYW4gY29tcGF0aWJsZSB0byB0aGUgRmxleENBTgpkZXZpY2V0
cmVlIGJpbmRpbmcsIGRvY3VtZW50aW5nIGl0cyBzZWNvbmQgcmVnaXN0ZXIgcmVnaW9uLCBhZGRp
dGlvbmFsCiJjb3JlIiBjbG9jaywgYW5kIGV4YW1wbGUgbm9kZS4KCj4gZGlmZiAtLWdpdCBhL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9uZXQvY2FuL2ZzbCxmbGV4Y2FuLnlhbWwg
Yi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbmV0L2Nhbi9mc2wsZmxleGNhbi55
YW1sCj4gaW5kZXggZjgxZDU2ZjdjMTJhNS4uNzE0OWQ2ZDFiMmI2YSAxMDA2NDQKPiAtLS0gYS9E
b2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbmV0L2Nhbi9mc2wsZmxleGNhbi55YW1s
Cj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9jYW4vZnNsLGZs
ZXhjYW4ueWFtbAoKWyAuLi4gXQoKPiBAQCAtMjIzLDMgKzI1OCwxMyBAQCBleGFtcGxlczoKPiAg
ICAgICAgICB0ZXJtaW5hdGlvbi1ncGlvcyA9IDwmZ3BpbzEgMCBHUElPX0FDVElWRV9MT1c+Owo+
ICAgICAgICAgIHRlcm1pbmF0aW9uLW9obXMgPSA8MTIwPjsKPiAgICAgIH07Cj4gKyAgLSB8Cj4g
KyAgICBjYW5AM2E4MDAwIHsKPiArICAgICAgICBjb21wYXRpYmxlID0gImFtbG9naWMsYTktZmxl
eGNhbiI7Cj4gKyAgICAgICAgcmVnID0gPDB4M2E4MDAwIDB4MzIwMD4sCj4gKyAgICAgICAgICAg
ICAgPDB4M2FiODAwIDB4M2M+Owo+ICsgICAgICAgIGludGVycnVwdHMgPSA8MCA4MiAxPjsKPiAr
ICAgICAgICBjbG9ja3MgPSA8JmNsa2NfcGVyaXBocyAxPiwgPCZjbGtjX3BlcmlwaHMgMj4sIDwm
Y2xrY19wZXJpcGhzIDM+Owo+ICsgICAgICAgIGNsb2NrLW5hbWVzID0gImNvcmUiLCAiaXBnIiwg
InBlciI7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIGNsb2NrcyBhbmQgY2xvY2stbmFtZXMgYmUg
bGlzdGVkIGJlZm9yZSBpbnRlcnJ1cHRzIGluIHRoaXMgZXhhbXBsZQpub2RlPyAgVGhlIGNhbm9u
aWNhbCBEVCBwcm9wZXJ0eSBvcmRlciBwdXRzIGNsb2NrcyBhbmQgY2xvY2stbmFtZXMgYWZ0ZXIK
cmVnIGFuZCBiZWZvcmUgaW50ZXJydXB0cy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgwNjQ1MTMuODU3OTk3LTEtemVsb25n
LmRvbmdAYW1sb2dpYy5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2lj
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1hbWxvZ2ljCg==

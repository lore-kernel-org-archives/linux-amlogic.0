Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2CB606A31F
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 14:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t+QzALvV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lWQ28jsg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xUFn2lIGZtdNuDI52tmimACboRBkfAS9TX2BjSCLRuk=; b=t+QzALvVG98iuwzIdfpv6eLV/R
	p5cwS5R+jjs+VCrD4GWZZG1IZm/SEWORKn7Gyr9dGZ0C8BfMMGZcfZyk/YbBTfpJzECb7u05ZgBty
	+r5eYC1l6dxS7sQySW0ZM41pBaEU0wkhiGPREcCOp6XAbTHxmsvzZSnlliwNK3hOokOEm61rZ+MZW
	3i3v4G10C9OXUQgaUmlO1Hf95Xe4BHy8FtAeqhVEgugcqp1fQUUdltbmOM0P6gR3aNVVtyLmgb2jJ
	npRdRyB5y7cGr73YpaImA1wudla35+X3AbF3bR1VamQ216ritnJpm6euWEN8ykKtXbpvVJ9o6Dx3x
	bQmYcsDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjg9-0000000FH0m-1Crm;
	Thu, 24 Dec 2026 14:20:25 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjg2-0000000FGyU-41Zt;
	Thu, 24 Dec 2026 14:20:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 12F0EC0D61A;
	Thu, 24 Dec 2026 14:20:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CCE91604ED;
	Thu, 24 Dec 2026 14:20:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B5052102F1ED1;
	Thu, 24 Dec 2026 15:20:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798122014; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=;
	b=lWQ28jsg7NrZYOtyGblI8UzDnJhcR9FWSi4wonWRCI8sKeqJXOk368zVYzFexdak14uXGn
	KCF8eEsJIjoLC+YNBFCb7CbihC13MVBim4j1DskRfPh21gTpfpYnhwqjA6caeH3lgVGd4X
	WoSGkVi46LloZHuVmACuWBwKruCehaD46OOdGCl/1iGuSHpdLWZ8xWK2vQphmhtHPzTZeT
	EQ/mfYimCHMsKTd36Q8DJtkmoDvyg59EJEUqr+FOX/5rjTzNV82dS3r+rf5gKT+Anlczbp
	eVoYciiM1XuNJiM07Kpn0fmVW5SNWRVCuBhvyOo8aK1V4AbXOM7ytK0dvY9RLQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:09 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:20:10 +0100
Message-ID: <875wwi4v6t.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_062019_138345_A1E8B692 
X-CRM114-Status: GOOD (  10.88  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTgvMTIvMjAyNiBhdCAyMDowNTowOSArMDEsIEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5
bGlicmUuY29tPiB3cm90ZToKCj4gY2xrX2NoYW5nZV9yYXRlKCkgaGFzIGl0cyBvd24gY29weSBv
ZiB0aGUgcGFyZW50IHN3aXRjaCBzZXF1ZW5jZSBvZgo+IF9fY2xrX3NldF9wYXJlbnQoKS4gVGhp
cyBjb3B5IGhhcyBubyBlcnJvciBoYW5kbGluZy4gSWYgdGhlIGhhcmR3YXJlCj4gcmVmdXNlcyB0
aGUgc3dpdGNoLCB0aGUgZnJhbWV3b3JrIGNvbnRpbnVlcyBhcyBpZiB0aGUgY2xvY2sgaGFzIHRo
ZSBuZXcKPiBwYXJlbnQuCj4KPiBVc2UgX19jbGtfc2V0X3BhcmVudCgpIGluIGNsa19jaGFuZ2Vf
cmF0ZSgpLiBXaGVuIHRoZSBjbG9jayBoYXMKPiBzZXRfcmF0ZV9hbmRfcGFyZW50KCksIF9fY2xr
X3NldF9wYXJlbnQoKSBjYW4gbm93IHByb2dyYW0gdGhlIHJhdGUKPiB0b2dldGhlciB3aXRoIHRo
ZSBwYXJlbnQuCj4KPiBJZiB0aGUgaGFyZHdhcmUgcmVmdXNlcyB0aGUgc3dpdGNoLCB0aGUgY2xv
Y2sgdHJlZSBub3cga2VlcHMgdGhlIG9sZAo+IHBhcmVudCwgYXMgdGhlIGhhcmR3YXJlIGRvZXMu
IGNsa19jaGFuZ2VfcmF0ZSgpIHN0aWxsIGRvZXMgbm90IHJlcG9ydAo+IHRoZSBlcnJvci4KPgo+
IEZpeGVzOiAzZmEyMjUyYjdhNzggKCJjbGs6IEFkZCBzZXRfcmF0ZV9hbmRfcGFyZW50KCkgb3Ai
KQo+IFNpZ25lZC1vZmYtYnk6IEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPgoK
UmV2aWV3ZWQtYnk6IE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+CgpJ
IGRvbid0IGtub3cgaWYgeW91IGludGVuZCB0byBwcmV2ZW50IHRoZXNlIGZpeGVzIHRvIGJlIGJh
Y2twb3J0ZWQgb3IKbm90PyBJZiB0aGF0J3MgdGhlIGNhc2UgSSB3b3VsZCByZWNvbW1lbmQgdG8g
ZXhwbGljaXRseSB0ZWxsIGl0IHdpdGggYQogQ2M6IHN0YWJsZS1uby1hdXRvc2VsIHRhZyAoSSBk
b24ndCByZW1lbWJlciB0aGUgZXhhY3QgbGluZSBmb3IKIHRoYXQpLiBJZiB5b3UgaG93ZXZlciBk
byBpbnRlbmQgdG8gc2VlIHRoZW0gYmFja3BvcnRlZCwgYW4gZXhwbGljaXQgdGFnCiBtaWdodCBi
ZSByZWxldmFudC4KCkNoZWVycywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

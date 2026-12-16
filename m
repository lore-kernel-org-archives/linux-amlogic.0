Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D688D606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wFU7xUv1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyKNJxCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+lt29UJn+kwUrl+5ITI+Pn8xjBoqCcRmPcDE8BgZkjI=; b=wFU7xUv1ePSdAYTmIN046bYk36
	s39uA5QbVenDTgn4r1PIQG1Om1xDSaLaWpbpNvzqSWAI1iCZLAxOnviVgrbye3A3lCS1GSLUOahbs
	YK9pcvtJHw1icie0OxyTWHYsp1d3mi7LayVRlSS2EaOlsfhmii4sGEM1pook1fr6gcQ0SLIQ2VX/1
	kRGzzfuOb30F/1sZkLltrrpS+RWNZWo3gLJRWvAwvLmQYcsRDtKRauzKVoOMrjlRQPlTmM7j35vbC
	YXGMIxSyKW9l36gSgDoFLY2oUldj+iM+Kqfv7sM7JVPYAWB6j9vbsArL9XbDt9Cn2la+lGz7z7onj
	ib+b/4vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn4G-0000000DY8V-3k4M;
	Wed, 16 Dec 2026 11:21:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn4F-0000000DY8M-2ksW
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:21:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FEBB622D6;
	Wed, 16 Dec 2026 11:21:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734001F00936;
	Wed, 16 Dec 2026 11:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420065;
	bh=nzU8UrMgbuAeTlWm1lCYN5/uhonOy7/np4576oEgLDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OyKNJxCD+RDaOVGlBkkb25EV2pC4IUHQa4+ODYTTN4aerfarcW7z3c5+xmawoY9T4
	 DA0i+Ldk7osDznGyNCfH7LYnqSDIoDt8cObBj2SgRYHCNdStwb4qwVTz3Iwcd5X0fF
	 DeJ/sn/DvRubm9ZygnXE8Mc1nfyrSq3kn7sptL+oOJYo2ITgPWSY3XKcO6hoYCkDLU
	 6zvfkon8BzPEvLVnulcnXTWTbwl0hqLhLk4MTeS2n7KfkByLPJejKqflOA3EqQ38Uk
	 4E14OMHNx20WeliHIO44DERJVjAgQzhGaaK4vy2sjiAwA6Gn36K6t6s0lafaDRHvWH
	 9qS9Ijj9T5tGA==
Message-ID: <sashiko-outbox-272878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-1-8589dad916ff@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:21:05 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHNvdW5k
OiBvcmRlciBjbG9ja3MgYmVmb3JlIGludGVycnVwdHMgaW4KICBhbWxvZ2ljLGd4YmItYXVkaW4K
LS0KCmNvbW1pdCBmMjA1NjE5ZTMwNjU4YTgwNDlhN2NjMDU2ZGUzNmNjMjVmZjNjYWEzCkF1dGhv
cjogVmFsZXJpbyBTZXR0aSA8dnNldHRpQGJheWxpYnJlLmNvbT4KCkFTb0M6IGR0LWJpbmRpbmdz
OiBhZGQgYW1sb2dpYyxneGJiLWF1ZGluCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZpY2UgVHJl
ZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhlIEFtbG9naWMgR1hCQi9HWEwKQVVESU4gYXVkaW8gaW5w
dXQgY29udHJvbGxlciBhbG9uZyB3aXRoIGEgaGVhZGVyIGRlZmluaW5nIGl0cyBEQUkgaW5kZXhl
cy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb3Vu
ZC9hbWxvZ2ljLGd4YmItYXVkaW4ueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy9zb3VuZC9hbWxvZ2ljLGd4YmItYXVkaW4ueWFtbAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0
Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMTlmNDBmZmNkYTRhNgo+IC0tLSAvZGV2L251bGwKPiAr
KysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc291bmQvYW1sb2dpYyxneGJi
LWF1ZGluLnlhbWwKPiBAQCAtMCwwICsxLDY5IEBACgpbIC4uLiBdCgo+ICsgIHJlZzoKPiArICAg
IG1heEl0ZW1zOiAxCj4gKwo+ICsgIHJlc2V0czoKPiArICAgIG1heEl0ZW1zOiAxCj4gKwo+ICsg
IGludGVycnVwdHM6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsKPiArICBjbG9ja3M6Cj4gKyAgICBp
dGVtczoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogQVVESU4gcGVyaXBoZXJhbCBjbG9jawo+ICsK
PiArICAiI3NvdW5kLWRhaS1jZWxscyI6Cj4gKyAgICBjb25zdDogMQo+ICsKPiArcmVxdWlyZWQ6
Cj4gKyAgLSBjb21wYXRpYmxlCj4gKyAgLSByZWcKPiArICAtIHJlc2V0cwo+ICsgIC0gaW50ZXJy
dXB0cwo+ICsgIC0gY2xvY2tzCj4gKyAgLSAiI3NvdW5kLWRhaS1jZWxscyIKClsgLi4uIF0KCj4g
KyAgICBhdWRpby1jb250cm9sbGVyQGEwMDAgewo+ICsgICAgICBjb21wYXRpYmxlID0gImFtbG9n
aWMsZ3hiYi1hdWRpbiI7Cj4gKyAgICAgIHJlZyA9IDwweGEwMDAgMHg0MDA+Owo+ICsgICAgICBy
ZXNldHMgPSA8JnJlc2V0IFJFU0VUX0FVRElOPjsKPiArICAgICAgaW50ZXJydXB0cyA9IDxHSUNf
U1BJIDcgSVJRX1RZUEVfRURHRV9SSVNJTkc+Owo+ICsgICAgICBzb3VuZC1uYW1lLXByZWZpeCA9
ICJBVURJTiI7Cj4gKyAgICAgICNzb3VuZC1kYWktY2VsbHMgPSA8MT47Cj4gKyAgICAgIGNsb2Nr
cyA9IDwmY2xrYyBDTEtJRF9JMlNfU1BESUY+Owo+ICsgICAgfTsKCltTZXZlcml0eTogTG93XQpT
aG91bGQgY2xvY2tzIGJlIGxpc3RlZCBiZWZvcmUgaW50ZXJydXB0cyBoZXJlPwoKRGV2aWNlIFRy
ZWUgYmluZGluZyBzY2hlbWFzIGFuZCBleGFtcGxlIG5vZGVzIGZvbGxvdyB0aGUgY2Fub25pY2Fs
CnByb3BlcnR5IG9yZGVyIChjb21wYXRpYmxlLCByZWcsIGNsb2NrcywgaW50ZXJydXB0cyksIHBs
YWNpbmcgY2xvY2tzCmFmdGVyIHJlZyBhbmQgYmVmb3JlIGludGVycnVwdHMuICBIZXJlIHByb3Bl
cnRpZXMsIHJlcXVpcmVkLCBhbmQgdGhlCmF1ZGlvLWNvbnRyb2xsZXJAYTAwMCBleGFtcGxlIG5v
ZGUgYWxsIGxpc3QgaW50ZXJydXB0cyBiZWZvcmUgY2xvY2tzLgoKLS0gClNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNi1hdWRpbi12Ni0w
LTg1ODlkYWQ5MTZmZkBiYXlsaWJyZS5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

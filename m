Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C37C606A32E
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 02:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dXEV+hOr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfdO7+JW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zM/PVyPXKo5cE+qhmlhCV2gleaaYc2fFL/8buKYJErA=; b=dXEV+hOr10d79OXRGo8bfEHcqy
	LrpsUcori+hh0bNj09nrTUp2MAFlctXQvx0nW0zdMAKQC/+7DWHFm17BFcK7OETgMWIPe13A8+5TH
	rP4CfB1f5HAKzyE/ip70yi95PU8Lg5VyX21mEBLERJDdgA+FXtlHqOYtFV8Lu201GOYma8aHu3GWN
	hKqriGEtOGYbNGWMjq3KhVVLqATzdBxMEhqXdzKU3cPtykREU8dGTA0hptFDXki7paxBZcVX5mRle
	I82zSW5Oeu6n6I0XD8QoErvyTYUugm4T/w2VTa+sjgg0FiRdZBO/vg/EgkSvAAyuARHsJHkAhPa9a
	av8naIyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTsu-0000000DhaL-1z2C;
	Thu, 10 Dec 2026 02:27:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTss-0000000Dha3-3XtI;
	Thu, 10 Dec 2026 02:27:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E26C2618CA;
	Thu, 10 Dec 2026 02:27:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D774F1F00A06;
	Thu, 10 Dec 2026 02:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869669;
	bh=kJiSP6INRCS/NB7sg7NqhNp1h7hdZb3j4CDo/+fWD8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LfdO7+JWghHn4R+x7ALfDyz6sMoO70365oMCoFAkk2H0sAzZF6eP/a4tWDHEoz4J9
	 iZFkgYKmqIY1TtfFmgVXlZ19Yi4ylY+k16lZsipdWTwEYV8aidcXwr8sfdZyUVKaQt
	 xXYEagyi4LTlw44aR1vbWUK4juDOmvJ0FkRMtsZZq8JxCN6ee5G8fa1pIFXDkA8QTj
	 EJdN4ZFdJCC3uxsqQlfPSRW7sLg4QXj9bvjei6NMIZtsyUHdhq1ghablWjF8H53IZw
	 zHi5wBSnWUOHq2nsqVYA30AXYQ10U/f9hp/AH36n/+RWNEF/i5O2sCMS8gbbSS5Ce7
	 5obOYCjqmpcWg==
Date: Thu, 10 Dec 2026 07:57:42 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@amlogic.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <axoK7e9-zaAP_O3J@debian>
References: <20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv>
 <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
 <179682183969.82809.15287481215543039766.b4-reply@b4>
 <20261210-re-mani-meson-pd-1@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-re-mani-meson-pd-1@iav.lv>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMDI6MjM6NDFBTSArMDIwMCwgSWdvciBWZWxrb3Ygd3Jv
dGU6Cj4gT24gV2VkLCAwOSBEZWMgMjAyNiAxODo0MDozOSArMDUzMCwgTWFuaXZhbm5hbiBTYWRo
YXNpdmFtIHdyb3RlOgo+ID4gVGhpcyBkYW5jZSBpcyBub3QgbmVlZGVkIHdpdGggdGhpcyBwYXRj
aDoKPiA+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXBjaS8yMDI2MTIwOTEzMDc0My42
MTk2NDUtMS1tYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbS8KPiAKPiBBZ3Jl
ZWQsIHYyIGRyb3BzIHRoZSBmbGFnIGFuZCBnb2VzIG9uIHRvcCBvZiB5b3VyIHBhdGNoLgo+IAo+
ID4gV2h5IGRvZXMgdGhlIGRyaXZlciBuZWVkIHRvIGNhcmUgaWYgdGhlIHBvd2VyLWRvbWFpbiBp
cyBwcmVzZW50IG9yIG5vdD8gSXQgY2FuCj4gPiBpbnZva2Ugc3VzcGVuZC9yZXN1bWUgd2l0aG91
dCBpdCB0b28uCj4gCj4gSXQgY2FuLCBidXQgSSBjYW4gb25seSB0ZXN0IFNNMSAoT0RST0lELUhD
NCkuIFRoZSBvdGhlciBib2FyZHMgd2l0aCBQQ0llCj4gZW5hYmxlZCBhcmUgYWxsIEcxMkIgKEto
YWRhcyBWSU0zLCBCYW5hbmEgUGkgTTJTL0NNNCwgTU5UIFJlZm9ybSAyKTsgSSBoYXZlCj4gbm9u
ZSBvZiB0aGVtLCBhbmQgd2l0aG91dCB0aGUgY2hlY2sgdGhleSB3b3VsZCBlbnRlciBMMiBhbmQg
cG93ZXIgdGhlIFBIWQo+IG9mZiBpbiBzdXNwZW5kIHVudGVzdGVkLiBBIGRldmljZSBhbGxvd2Vk
IHRvIHdha2UgdGhlIHN5c3RlbSBmcm9tIEQzY29sZAo+IHdvdWxkIHRoZW4gYmUgbGVmdCB3aXRo
b3V0IGEgd2FrZSBwYXRoOiB0aGUgbWVzb24gYmluZGluZyBoYXMgbm8gV0FLRSMKPiBsaW5lLiBJ
ZiBzb21lb25lIHdpdGggc3VjaCBhIGJvYXJkIGNhbiB0ZXN0IGl0LCBJJ2xsIGRyb3AgdGhlIGNo
ZWNrOwo+IG90aGVyd2lzZSBJJ2Qga2VlcCB0aGUgY2hhbmdlIHRvIHdoYXQgSSBjYW4gcnVuLgoK
SWYgdGhlIGJpbmRpbmcgZG9lc24ndCBkZXNjcmliZSBXQUtFIyBzaWduYWwsIHRoZW4gaXQgbWVh
bnMgV0FLRSMgaXMgbm90CnN1cHBvcnRlZC4gU28geW91IGRvIG5vdCBuZWVkIHRvIHdvcnJ5IGFi
b3V0IGJyZWFraW5nIGFuIHVuc3VwcG9ydGVkIGZlYXR1cmUuCgotIE1hbmkKCi0tIArgrq7grqPg
rr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxp
bmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

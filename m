Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14F7606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 06:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I2lRWz0B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8MHUKsP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cj8edrQCF9O56UUPb1XjKQtObzMsgUqg/NpXmzoR/Vg=; b=I2lRWz0BgB/I0nAH/GxYZv/Min
	j61clE5zEJNm3fxs2041p1C7ygO3se4IrebKSh5+DsmBFVAUvRZJ2g6aRTl8aBDDhULMQ4Wy+sr39
	dXsfFzKzlJnHAzlyS9NEQ4JlQbIwwlt+L8v8rhT+twoXk1YS9ZsgqSIz50YFPfv/jr/SOFkkoaF+y
	zOXBLbVjjJppiKVS1zLt0C1FI/p2uIo6fOiMjprd9HxZtwGV39/YI2jpK/eGzd5C+MgST9zfSZTbh
	dW/CR6ChypUsHYA6raeukggf9a5g/P0r3dG0paFyg5xKWRU1CDmQdvC1OS1Pwq5yuaiG1lYm/317B
	CwSykxiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Bc-0000000Fs8v-2C8Q;
	Thu, 17 Dec 2026 06:41:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Ba-0000000Fs8a-20Vh;
	Thu, 17 Dec 2026 06:41:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85A3D60E12;
	Thu, 17 Dec 2026 06:41:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0571F00936;
	Thu, 17 Dec 2026 06:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489713;
	bh=8b/asTrpp2KghF+aHRe268M44q47IucChGsk7XPiqTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F8MHUKsPvE+JTRXjeFVB+zTjDvn1SqL6G5R7zXZnsKTU/Cw+0jAyit8zUmuNaz6n6
	 ZW8/QkyGsAZcganp+E0KmaVAsx4kAxF05vVxMae6kaBoMaEc8V21s/LqRkl9DVKwuC
	 bLQgiDDiqAdFy46vlAX9qCFuIKciOIhvCqn9UPhBsNukvj22EJ2iH6clbhcVpQBo3t
	 LaIU3K03ap59z1cXcEc+JNx4VlO6QOKGnwM/GWSCyYsvtcZT4neA++nddjabmNvAxr
	 0lcaUsKhZiZ4s6QLR6llOzqd/Dp00aZMPWhhIP+d+cJ1P5LIotboMLnKwoUU9uYvqC
	 eYgwCXwZIM6rQ==
Date: Thu, 17 Dec 2026 12:11:43 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@amlogic.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <ayODANTynIlnSsRh@debian>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
 <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMTA6MTE6NTVBTSArMDUzMCwgS3Jpc2huYSBDaGFpdGFu
eWEgQ2h1bmRydSB3cm90ZToKPiAKPiAKPiBPbiAxMi8xNy8yMDI2IDEyOjMzIEFNLCBJZ29yIFZl
bGtvdiB3cm90ZToKPiA+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDE0OjI4ICswNTMwLCBLcmlz
aG5hIENoYWl0YW55YSBDaHVuZHJ1IHdyb3RlOgo+ID4+IE9uIDEyLzEyLzIwMjYgMTowNyBBTSwg
SWdvciBWZWxrb3YgdmlhIEI0IFJlbGF5IHdyb3RlOgo+ID4+PiBPbiBTTTEgdGhlIGNvbnRyb2xs
ZXIgc2l0cyBpbiB0aGUgUENJRSBwb3dlciBkb21haW4sIHdoaWNoIGdlbnBkCj4gPj4+IHN3aXRj
aGVzIG9mZiBpbiB0aGUgbm9pcnEgc3VzcGVuZCBwaGFzZS4gIFRoZSBkcml2ZXIgaGFzIG5vIFBN
Cj4gPj4+IGNhbGxiYWNrcywgc28gdGhlIGNvbnRyb2xsZXIgY29tZXMgYmFjayB1bnByb2dyYW1t
ZWQgYW5kIHRoZSBmaXJzdAo+ID4+PiBjb25maWcgYWNjZXNzIHRvIHRoZSBSb290IFBvcnQgYWZ0
ZXIgcmVzdW1lIGhhbmdzIHRoZSBDUFUuCj4gPj4gSWYgZ2VucGQgaXMgcG93ZXJpbmcgb2ZmIHRo
ZW4geW91IGNhbiB1c2UgR0VOUERfRkxBR19BTFdBWVNfT04gb24gdGhhdCBwb3dlcgo+ID4+IGRv
bWFpbi4KPiA+IFRoZSBmbGFnIGlzIHBlciBkb21haW4uIGdlbnBkIHJlcXVpcmVzIGFuIGFsd2F5
cy1vbiBkb21haW4gdG8gYmUgb24gYXQKPiA+IGluaXQsIHNvIG1lc29uLWVlLXB3cmMgd291bGQg
aGF2ZSB0byBwb3dlciB0aGUgUENJRSBkb21haW4gYXQgcHJvYmUgb24KPiA+IGV2ZXJ5IFNNMSBi
b2FyZCwgYWxzbyB3aGVyZSBQQ0llIGlzIGRpc2FibGVkLCBhbmQgZ2VucGQgd291bGQgbmV2ZXIK
PiA+IHN3aXRjaCBpdCBvZmYuIFNldHRpbmcgdGhlIGZsYWcgb25seSB3aGVuIHRoZSBib290bG9h
ZGVyIGxlZnQgdGhlCj4gPiBkb21haW4gb24sIGFzIHRoZSBkcml2ZXIgZG9lcyBmb3IgVlBVLCBt
YWtlcyB0aGUgZml4IGRlcGVuZCBvbiB0aGUKPiA+IGJvb3Rsb2FkZXIuCj4gSSB3b3VsZCBzdWdn
ZXN0IHRvIHNlZSB0aGlzIHNlcmllcyBbMV0gYW5kIGluY29ycG9yYXRlIGdlbnBkIHBhdGNoZXMs
IHdoaWNoCj4gYWxsb3dzIHRoZSBjb250cm9sbGVyIGRyaXZlciB0byBkZWNpZGUgdG8gdHVybiBv
ZmYgb3IgdHVybiBvbiB0aGUgR0RTQyB0byB5b3VyCj4gc2VyaWVzLgo+IAoKSSBoYXRlIHVzaW5n
IEdFTlBEX0ZMQUdfQUxXQVlTX09OIGluIEdEU0MgcHJvdmlkZXJzIGFzIGl0IGFsd2F5cyBrZWVw
cyB0aGUgcG93ZXIKZG9tYWluIE9OLCBjYXVzaW5nIHBvd2VyIGRyYWluIGV2ZW4gZHVyaW5nIHN1
c3BlbmQuIEJ1dCBJIGRvIGxvdmUgdG8gc2VlCmNvbnRyb2xsZXIgZHJpdmVycyBtYWtpbmcgdXNl
IG9mIGdlbnBkIEFQSXMgbGlrZSBkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZSgpIHRvCmR5bmFtaWNh
bGx5IGNvbnRyb2wgdGhlIGdlbnBkIHN0YXRlLgoKVGhhdCBiZWluZyBzYWlkLCBtYWtpbmcgdXNl
IG9mIGRldl9wbV9nZW5wZF9zZXRfaHdtb2RlKCkgQVBJIGlzIG5vdApzdHJhaWdodGZvcndhcmQg
YXMgaXQgaW52b2x2ZXMgbW9kaWZ5aW5nIGNsaywgcGh5IGFuZCBvdGhlciBwbGF0Zm9ybSBkcml2
ZXJzLgpTbyBmb3IgdGhlIHRpbWUgYmVpbmcsIEknbSBPSyB3aXRoIHRoZSBpbXBsZW1lbnRhdGlv
biBvZiB0aGlzIHNlcmllcy4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCv
jSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9n
aWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

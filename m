Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED380606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 13:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PMZprmbU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVLSFGmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f9pA4Pr1EM9tVLuUcbYc4PcjVGpoQN9gXhfazEgDbGI=; b=PMZprmbU3FcwfuRa8sx4QCHuwY
	cppLEPkIMkpo8VUI1mpDaVxgTiK0C1zaoXOT0B1s41G6UlTNYbEO3Hd+CNHMZqGwkKT+qqsJG1y9A
	h4n36utKReb/8pZIM+6NU+h7uVaB1cxet+INl55CNSzciSb3vCVTjWH5S+8a7RVYLx3UgvJv0qGy8
	TbIO1L3EPS3/gjnzXdJLoBfOMGN0smEohmLNBLYUK3B7M5ebFWVClHJvrMMRhBIYG2rHo0pX6kW0N
	7KWkgs5/g+EZ8KtclDZa2mcYe9gIeSFcTM9cfXlWsvVEWWl6kwwUlhpVxaQVt2UgIGrkbkC8RI0i2
	sgrIgUuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYTa-00000002h6y-0RtK;
	Fri, 18 Dec 2026 13:58:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYTM-00000002h5O-0oZG
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 13:58:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 354BE61D24;
	Fri, 18 Dec 2026 13:58:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262CC1F000E8;
	Fri, 18 Dec 2026 13:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602291;
	bh=yP4hJlGmkd3PJzBC1J+EwJ2/W+s/vSRKG/ljScE7DYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SVLSFGmR/vYFWYRDkefmyxeXd4njsaxcnZ+NAzGq6sHZHNxfVGKVnINTHKMUzgtnj
	 lTLitiChelyruo+VnIFw3y+a7Scxs8on302BapBaEjH3lHhJh6pPB5quEhWOpudrAV
	 caoLu6HfRg6IRYWfQwwwqcruz1lpkAVaYaJgCu1IGZeuC2GUzT8Ypzq/vGWsfIre0s
	 kkkaVacBrdjdfnt6vWVNcuudQP1V0V3ef0tluDMnv2RcGeEWL5AASeFnkLzRFmaQHt
	 2GA6cglnnJJKbVvsExlbDhDqfr/VH1whCefMU4YWDC8p/gRcoATiIcqKsfYPpL8G2m
	 8w5uOQSwy+v9w==
Message-ID: <sashiko-outbox-277825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/20] drm/meson: add common VPU block definitions
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-8-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-8-f693ed1dc1d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:58:09 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21lc29uOiBWRF9IX1NU
QVJUKCkgaW5uZXIgbWFzayBHRU5NQVNLKDEzLCAwKSBleGNlZWRzIDEyLWJpdAogIEZJRUxEX1BS
RVAKLS0KCmNvbW1pdCA2YTA5YjA0ZjU3MDZjOWMyMmYxNTNlZGRmYzQyMzM3MzE2OTE2YmM5CkF1
dGhvcjogQW8gWHUgPGFvLnh1QGFtbG9naWMuY29tPgoKZHJtL21lc29uOiBhZGQgY29tbW9uIFZQ
VSBibG9jayBkZWZpbml0aW9ucwoKVGhpcyBjb21taXQgYWRkcyBtZXNvbl9ibG9ja19jb21tb24u
aCB3aXRoIHNoYXJlZCByZWdpc3RlciBmaWVsZApkZWZpbml0aW9ucywgZm9ybWF0IG1hcHBpbmdz
LCBhbmQgaGFyZHdhcmUgY29uZmlndXJhdGlvbiBtYWNyb3MgZm9yIHRoZQpNZXNvbiBWUFUgT1NE
IGFuZCB2aWRlbyBibG9ja3MuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24v
YmxvY2tzL21lc29uX2Jsb2NrX2NvbW1vbi5oIGIvZHJpdmVycy9ncHUvZHJtL21lc29uL2Jsb2Nr
cy9tZXNvbl9ibG9ja19jb21tb24uaAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAw
MDAwMDAwMDAwMC4uNzQ1MjcxY2FhMTMwZQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJz
L2dwdS9kcm0vbWVzb24vYmxvY2tzL21lc29uX2Jsb2NrX2NvbW1vbi5oCgpbIC4uLiBdCgo+ICsv
KiBWUFBfUE9TVEJMRU5EX1ZEMV9IX1NUQVJUX0VORCAqLwo+ICsjZGVmaW5lIFZEX0hfRU5EKHZh
bHVlKQkJCUZJRUxEX1BSRVAoR0VOTUFTSygxMSwgMCksIHZhbHVlKQo+ICsjZGVmaW5lIFZEX0hf
U1RBUlQodmFsdWUpCQlGSUVMRF9QUkVQKEdFTk1BU0soMjcsIDE2KSwgXAo+ICsJCQkJCQkgICAo
KHZhbHVlKSAmIEdFTk1BU0soMTMsIDApKSkKCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIGlu
bmVyIG1hc2sgaW4gVkRfSF9TVEFSVCgpIGJlIEdFTk1BU0soMTEsIDApIGluc3RlYWQgb2YKR0VO
TUFTSygxMywgMCk/CgpUaGUgdGFyZ2V0IGZpZWxkIEdFTk1BU0soMjcsIDE2KSBpcyAxMiBiaXRz
IHdpZGUsIG1hdGNoaW5nIFZEX0hfRU5EKCksIHdoaWxlCkdFTk1BU0soMTMsIDApIHByZXNlcnZl
cyAxNCBiaXRzLiAgQW55IGNvbXBpbGUtdGltZSBjb25zdGFudCB3aXRoIGJpdCAxMiBvcgoxMyBz
ZXQgd2lsbCBmYWlsIHRoZSBGSUVMRF9QUkVQKCkgYnVpbGQgY2hlY2ssIGFuZCBhdCBydW50aW1l
IHRob3NlIHVwcGVyCnR3byBiaXRzIGFyZSBtYXNrZWQgb2ZmIGFueXdheS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtbWVz
b24tdnB1LXBpcGVsaW5lLXYxLTAtZjY5M2VkMWRjMWQ5QGFtbG9naWMuY29tP3BhcnQ9OAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

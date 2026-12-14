Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F9E606A680
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 20:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=coF2tvf0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aug72eL1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AOI7beb/MLFPg9nipWC6qRp6z7R1OmAB7p4CSHHmmMg=; b=coF2tvf05yGlAXYldcueJoBg/W
	WpHDcH0OO3f69DKOfb+pJ/PBGBq54i+D+0cJK3DpvjIBiBYGfouDtxzYjwn3EtGRBbaKBmJOByH/b
	zwK9Xhg85tiIgQA+hO5jOwzBHknb+Bz5BZq+45knKGsB9JppOIvKH2/EpBKIu8DDR2joLmQ48Btu1
	CXHUK/Ys2OWO/p92HCXM+WUa7qnoDhNH70syljaBU5WuyfgYu9LZhoBuiThHV9wvCI2aQWVh2jpKP
	iyHJA+Mpo6gFylR4vNwolxFr+FQEzWuw7XdK0TqJTdSbNx7kOqkIzFuP68NTs/y9XZgXeAbfT3lEn
	/DgDe3hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCL4-00000008o9d-08PN;
	Mon, 14 Dec 2026 20:08:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCL3-00000008o9U-1QkA
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 20:08:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6124360245;
	Mon, 14 Dec 2026 20:08:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937AD1F00936;
	Mon, 14 Dec 2026 20:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278880;
	bh=Q5GlCsuLkktFxagr4QYc+5GqaG5KCt8sZjn9pHL1IkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aug72eL1qNWYK3V1aU+z49Bb282US+J5l2dE2LJVhyFCFqnFvHYWwStvaTKPhHYGk
	 dwGmW54cHP2buxHvnOEfdvH2eQW6L89V7MBV+riKEL9zoUoRxvSi7U83eo6HYaBu15
	 P4jJ8Inuxn/JUkbmrt/vgZNs3yDe6T5/PBdpzosrqRxgAPa3EZFNpr9xqNPPjPmQqa
	 pamkWnDxqEeGSznkyqFegUSksnlMCVMe4Ui1nH9bOaFhTDwBNVy8E7OkaBDK2kJrUZ
	 BVVehECdxG4GVtfuohMpZ8HkJE4dL4PgV9ATuHyIWEOAt8g+96ab4a63pTVekNh/qm
	 OKJh3LchszIbA==
Message-ID: <sashiko-outbox-269405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock
 to PWM controller nodes
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-3-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
 <20261214-add-t7-sys-pwm-clk-v5-3-72108de3dd4e@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:07:58 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogdGhpcmQgUFdNIGNsb2NrIGJyZWFrcyBwd20tbWVzb24gd2l0aG91dAogIGRyaXZlciB1
cGRhdGUKLS0KCmNvbW1pdCBhMThkMjUxODY0OWQ2MzlmZWE4NzdiNjdlZWUwODBmYzAwY2QwODA5
CkF1dGhvcjogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+Cgphcm02
NDogZHRzOiBhbWxvZ2ljOiBhMS1jMy1zNC10NzogQWRkIGJ1cyBjbG9jayB0byBQV00gY29udHJv
bGxlciBub2RlcwoKVGhpcyBjb21taXQgYWRkcyB0aGUgc3lzdGVtIGJ1cyBjbG9jayBhcyBhIHRo
aXJkIGVudHJ5IGluIGNsb2NrcyBhbmQgc2V0cwpjbG9jay1uYW1lcyB0byAiY2hhbm5lbC1hIiwg
ImNoYW5uZWwtYiIsICJidXMiIG9uIHRoZSBQV00gY29udHJvbGxlciBub2RlcwphY3Jvc3MgdGhl
IEFtbG9naWMgQTEsIEMzLCBTNCwgYW5kIFQ3IGRldmljZSB0cmVlcy4KClsgLi4uIF0KCj4gZGlm
ZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1zNC5kdHNpIGIvYXJj
aC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LmR0c2kKPiBpbmRleCBhMGI0N2M1MDVh
YjUzLi44ZjZiYzUwYWQyNWNiIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1s
b2dpYy9tZXNvbi1zNC5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21l
c29uLXM0LmR0c2kKClsgLi4uIF0KCj4gQEAgLTcyMSw3ICs3MjksOSBAQCBwd21faWo6IHB3bUA2
MDAwMCB7Cj4gIAkJCQljb21wYXRpYmxlID0gImFtbG9naWMsbWVzb24tczQtcHdtIjsKPiAgCQkJ
CXJlZyA9IDwweDAgMHg2MDAwMCAweDAgMHgyND47Cj4gIAkJCQljbG9ja3MgPSA8JmNsa2NfcGVy
aXBocyBDTEtJRF9QV01fST4sCj4gLQkJCQkJIDwmY2xrY19wZXJpcGhzIENMS0lEX1BXTV9KPjsK
PiArCQkJCQkgPCZjbGtjX3BlcmlwaHMgQ0xLSURfUFdNX0o+LAo+ICsJCQkJCSA8JmNsa2NfcGVy
aXBocyBDTEtJRF9QV01fSUo+Owo+ICsJCQkJY2xvY2stbmFtZXMgPSAiY2hhbm5lbC1hIiwgImNo
YW5uZWwtYiIsICJidXMiOwo+ICAJCQkJI3B3bS1jZWxscyA9IDwzPjsKPiAgCQkJCXN0YXR1cyA9
ICJkaXNhYmxlZCI7Cj4gIAkJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIGFkZGluZyB0aGlz
IHRoaXJkIGNsb2NrIGJyZWFrIHB3bS1tZXNvbiBwcm9iaW5nIHdoZW4gdGhpcyBEVFMgY2hhbmdl
IGlzCm1lcmdlZCBvciBib290ZWQgd2l0aG91dCB0aGUgY29tcGFuaW9uIGRyaXZlciB1cGRhdGU/
CgpTaW5jZSA2ZGE2ZDhiZWIyN2UgKCJwd206IG1lc29uOiBVc2UgYnVsayBBUEkgZm9yIHBlci1j
aGFubmVsIGNsb2NrcyIpLAptZXNvbl9wd21faW5pdF9jaGFubmVsc19wZXJfY2hhbm5lbF9jbGso
KSBmZXRjaGVzIGFsbCBjbG9ja3Mgd2l0aApkZXZtX2Nsa19idWxrX2dldF9hbGwoKSBhbmQgcmV0
dXJucyAtRUlOVkFMIHdoZW4gdGhlIGNvdW50IGlzIG5vdCAyLgoKV2l0aG91dCBjb21taXQgInB3
bTogbWVzb246IEFkZCBvcHRpb25hbCBidXMgY2xvY2sgZm9yIFM0IFBXTSIsIGFsbCAyMgp1cGRh
dGVkIGFtbG9naWMsbWVzb24tczQtcHdtIG5vZGVzIGZhaWwgdG8gcHJvYmUsIGJyZWFraW5nIGFj
dGl2ZSBjb25zdW1lcnMKc3VjaCBhcyB0aGUgYm9vdC1vbiB2ZGRjcHUgcHdtLXJlZ3VsYXRvciBv
biBtZXNvbi1zNC1zODA1eDItYXEyMjIuZHRzLgoKQmVjYXVzZSBhcmNoL2FybTY0L2Jvb3QvZHRz
L2FtbG9naWMvIGFuZCBkcml2ZXJzL3B3bS8gYXJlIG1lcmdlZCB2aWEKc2VwYXJhdGUgdHJlZXMs
IHRha2luZyB0aGlzIHBhdGNoIGluZGVwZW5kZW50bHkgYnJlYWtzIHRoZSBzb2MtZHQgYnJhbmNo
LApjcm9zcy10cmVlIGJpc2VjdGlvbiwgYW5kIG9sZGVyIGtlcm5lbHMgYm9vdGluZyBhIG5ld2Vy
IERUQi4gIFRoaXMgc2hvdWxkCndhaXQgZm9yIHRoZSBkcml2ZXIgcGF0Y2ggaW4gbWFpbmxpbmUg
b3Igc2hhcmUgYW4gaW1tdXRhYmxlIGJyYW5jaC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTQtYWRkLXQ3LXN5cy1wd20tY2xr
LXY1LTAtNzIxMDhkZTNkZDRlQGFsaWVsLmZyP3BhcnQ9MwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

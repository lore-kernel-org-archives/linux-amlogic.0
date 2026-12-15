Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98787606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qkf/1Fwg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omJp+Jk8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xsWD+xuzngIwQurnXU7GeB9M/VRx3SnYakiHOFLDQ9A=; b=qkf/1Fwg4tcWCH2m9gus+/JN0N
	gCjfsiood5dhDd/oYIymZXB5O+hRNZnU5AI0IWuZ17bo7u1/blcn8NHF9D7dC75BZDIvPqn/7PFAA
	kzEn70yP+LN7jGLRM+xXmA2ZPSw3+oNoZPwEL5X1V4QtsmHlWLMD6PrHIaozdR6Lugv84rq5c1qVZ
	KbFElWORvwiRPE1M9/y3/NzitLbLaM1RnT0VhtgITUVNes5A9uwxlMSjRiRjv120U/l7ADt5OFAG9
	OX79/0SNsMIJ44CGM2oSu82C49gtVBeOu645FVclrJ5WsGsXegq5nxzhD99cmgkLOdVfvxcML4hJA
	8lvMkFLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbgc-0000000Bodu-3yhu;
	Tue, 15 Dec 2026 23:11:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbga-0000000Bodl-3xPc;
	Tue, 15 Dec 2026 23:11:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0276C600D8;
	Tue, 15 Dec 2026 23:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA801F00936;
	Tue, 15 Dec 2026 23:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376315;
	bh=SCPElogKWxmdpUKZWGmlcTKAUoy24au+hBsg2G1/kS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=omJp+Jk8RpAO4hNkn3JVFJsYWgfZjxQ3Otw5M/rfUsUsGKuf8NixprX5m2mW284jm
	 bI6bO4eAyxCdGQivohIVzrer9y9FHP3VvLn417+vQpLbLH6QW0GP91iDWslopOp09J
	 9cD04nGu1mcSltP7mJH4BqSkiomFrwt9kVeaEDc7xCJvvCASkgQfsx/xy9fo0ZqylC
	 MuAJLMppxKl67hbIxhJtKY50XoyOsPXP9RLM1HzdwS2lvFFt2KmwKwYizWH7oD6QE+
	 QwT4UfbjM5RZuWP9Gm5+FQzGnfZT6ns6WqbsHAdZcmtQUu//KLOvYnM1N8TDcRz4Wk
	 YHXziTD/5aDAg==
Message-ID: <sashiko-outbox-271569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261215230037.460215-5-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-5-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:11:51 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBQQ0k6
IGFtbG9naWMsdDctcGNpZSBjb25kaXRpb25hbCBvbWl0cyByZXF1aXJlZAogIHBvd2VyLWRvbWFp
bnMKLSBbTG93XSBkdC1iaW5kaW5nczogUENJOiBhbWxvZ2ljLHQ3LXBjaWUgcmVxdWlyZXMgaW52
YWxpZCBzbnBzLGR3LXBjaWUKICBmYWxsYmFjawotLQoKY29tbWl0IDc3ZWRkMzlmNmI4M2QyNGFj
YjJiMGJlN2RmMTMwMzhjODczOGMwMWEKQXV0aG9yOiBMdWNhcyBUYW51cmUgPHRhbnVyZUBsaW51
eC5jb20+CgpkdC1iaW5kaW5nczogUENJOiBhbWxvZ2ljLGF4Zy1wY2llOiBhZGQgVDcKClRoaXMg
Y29tbWl0IGFkZHMgdGhlIGFtbG9naWMsdDctcGNpZSBjb21wYXRpYmxlIHRvIHRoZSBBbWxvZ2lj
IEFYRyBEV0MKUENJZSBiaW5kaW5nIGFuZCByZXF1aXJlcyBhIG1lbW9yeS1yZWdpb24gcHJvcGVy
dHkgZm9yIFQ3IG5vZGVzLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3BjaS9hbWxvZ2ljLGF4Zy1wY2llLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvcGNpL2FtbG9naWMsYXhnLXBjaWUueWFtbAo+IGluZGV4IGQ2N2NiN2E4
NTBhMzcuLjc1NjUzNzFjYjgzZDYgMTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3BjaS9hbWxvZ2ljLGF4Zy1wY2llLnlhbWwKPiArKysgYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGNpL2FtbG9naWMsYXhnLXBjaWUueWFtbAo+IEBAIC0x
NSw2ICsxNSwxNyBAQCBkZXNjcmlwdGlvbjoKPiAgYWxsT2Y6Cj4gICAgLSAkcmVmOiAvc2NoZW1h
cy9wY2kvcGNpLWhvc3QtYnJpZGdlLnlhbWwjCj4gICAgLSAkcmVmOiAvc2NoZW1hcy9wY2kvc25w
cyxkdy1wY2llLWNvbW1vbi55YW1sIwo+ICsgIC0gaWY6Cj4gKyAgICAgIHByb3BlcnRpZXM6Cj4g
KyAgICAgICAgY29tcGF0aWJsZToKPiArICAgICAgICAgIGNvbnRhaW5zOgo+ICsgICAgICAgICAg
ICBjb25zdDogYW1sb2dpYyx0Ny1wY2llCj4gKyAgICB0aGVuOgo+ICsgICAgICByZXF1aXJlZDoK
PiArICAgICAgICAtIG1lbW9yeS1yZWdpb24KPiArICAgIGVsc2U6Cj4gKyAgICAgIHByb3BlcnRp
ZXM6Cj4gKyAgICAgICAgbWVtb3J5LXJlZ2lvbjogZmFsc2UKCltTZXZlcml0eTogTG93XQpTaG91
bGQgdGhpcyB0aGVuOiBibG9jayBhbHNvIHJlcXVpcmUgcG93ZXItZG9tYWlucyBvbiBhbWxvZ2lj
LHQ3LXBjaWU/CgpJbiBkcml2ZXJzL3BtZG9tYWluL2FtbG9naWMvbWVzb24tc2VjdXJlLXB3cmMu
YywgdDdfcHdyY19kb21haW5zIHJlZ2lzdGVycwpQV1JDX1Q3X1BDSUVfSUQgd2l0aG91dCBHRU5Q
RF9GTEFHX0FMV0FZU19PTiwgc28gZ2VucGQgcG93ZXJzIGl0IG9mZiBhcwp1bnVzZWQgaWYgYSBu
b2RlIG9taXRzIHBvd2VyLWRvbWFpbnMuICBMaXN0aW5nIHBvd2VyLWRvbWFpbnMgaGVyZSBsZXRz
CmR0YnNfY2hlY2sgY2F0Y2ggbWlzc2luZyBwaGFuZGxlcyBvbiBUNyB3aXRob3V0IHJlcXVpcmlu
ZyBpdCBvbiBBWEcvRzEyQS4KClsgLi4uIF0KCj4gQEAgLTMzLDYgKzQ1LDcgQEAgcHJvcGVydGll
czoKPiAgICAgICAgLSBlbnVtOgo+ICAgICAgICAgICAgLSBhbWxvZ2ljLGF4Zy1wY2llCj4gICAg
ICAgICAgICAtIGFtbG9naWMsZzEyYS1wY2llCj4gKyAgICAgICAgICAtIGFtbG9naWMsdDctcGNp
ZQo+ICAgICAgICAtIGNvbnN0OiBzbnBzLGR3LXBjaWUKCltTZXZlcml0eTogTG93XQpTaG91bGQg
YW1sb2dpYyx0Ny1wY2llIG9taXQgdGhlIGdlbmVyaWMgc25wcyxkdy1wY2llIGZhbGxiYWNrIGNv
bXBhdGlibGU/CgpVbmxpa2UgQVhHIGFuZCBHMTJBLCBhbWxvZ2ljLHQ3LXBjaWUgaXMgYSBuZXcg
Y29tcGF0aWJsZSB3aXRoIG5vIEFCSQpoaXN0b3J5LCBhbmQgcGNpZS1kZXNpZ253YXJlLXBsYXQg
Y2Fubm90IGRyaXZlIFQ3IGhhcmR3YXJlICh3aGljaCBuZWVkcwpNZXNvbiBjbG9ja3MsIHJlc2V0
cywgUEhZLCBjZmcgcmVnaXN0ZXJzLCBhbmQgU01DIGNhbGxzIGZvciB0aGUgRE1BCndpbmRvdyku
CgpXaXRoIENPTkZJR19QQ0lFX0RXX1BMQVRfSE9TVD15LCB0aGUgYnVpbHQtaW4gcGNpZS1kZXNp
Z253YXJlLXBsYXQgZHJpdmVyCm1hdGNoZXMgc25wcyxkdy1wY2llIGFoZWFkIG9mIG1vZHVsYXIg
cGNpLW1lc29uIGFuZCBwcm9iZXMgdGhlIG5vZGUgdW50aWwKZHdfcGxhdF9hZGRfcGNpZV9wb3J0
KCkgZmFpbHMgb24gcGxhdGZvcm1fZ2V0X2lycShwZGV2LCAxKSwgbG9nZ2luZyBhCnNwdXJpb3Vz
ICJJUlEgaW5kZXggMSBub3QgZm91bmQiIGVycm9yLgoKVXNpbmcgb25lT2YgaW4gcHJvcGVydGll
cy5jb21wYXRpYmxlIHdvdWxkIGtlZXAgc25wcyxkdy1wY2llIG9ubHkgZm9yIHRoZQpsZWdhY3kg
Y29tcGF0aWJsZXMgd2hpbGUgbWFraW5nIGFtbG9naWMsdDctcGNpZSBzdGFuZGFsb25lLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIxNTIzMDAzNy40NjAyMTUtMS10YW51cmVAbGludXguY29tP3BhcnQ9NAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

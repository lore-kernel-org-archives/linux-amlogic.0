Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF59F606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 18:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aWL7wde1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpAPOYMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AQe9jIZ7wTdgHP2KcF5yhD9JzV/Q1Nr5U1OjorotG3A=; b=aWL7wde1mCCFGOtog+qyf9KocD
	qIhticLB/h0QV+YFZ/Y+LTBuWhPCX7GIHQ3xBtm0YH8T3PmfnTnVWkYqaTkXbwSIHSj1KWgcyK3Ov
	QRpGvKldI1qoZXyegzR3bU59eUHauSvUrWiNSkTLvKl5GZcZLxbCxV63rYitfyYQ7MbT66wbUHFxZ
	XkwlU1Y8uuj25p6HV69L8sv/3q4nnrQeX0qd1q7hdXFx9RBJ+Hv8NINonykicXDr0QxDEpQbUFmpC
	nRmJ+eyb4HgdIpOYb/+eQY17XL/n6FC3beRoCZlCXX+RoE/nk4J25+tX4vPSlqAE6ZfNUG61pLtWg
	NuqOfEsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGOW-000000008nA-26oU;
	Thu, 17 Dec 2026 18:40:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGOV-000000008mi-16P8
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 18:39:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C2F243016;
	Thu, 17 Dec 2026 18:39:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4841F000D9;
	Thu, 17 Dec 2026 18:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532798;
	bh=RYfuyXiqzXTm7tbeLWmGcZM+S9fFXAKJfNLH0Rn9s6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UpAPOYMCTdfUtx1eEJEF/O6UzDBTuiwcNTYqlnkMe2VEPP/SefZK5t2e0of3SJxUT
	 ct8CY5P61yJDY7646XK4Ot2YtCcXWIj2ByPV8mWllmouFn/z6Yv7FLRCURFvy0a6d8
	 sjiwqLdBtJLXlynBiuY9xsYH1vCnEXP9CP1t9T8F0eamC9pfrT9GJ0Ajjoc+RAwOS3
	 B7QXIakMTtng+fyUZCQqOIRjkmXyHDUpirb5kE/fQ9enC6S5O5G3eQo83nrtGQzJAh
	 9VhgDTtveAmFWVAZIiB33E0ikBI/Rxj/Y0ZJZ+kAjz0Vm3imq0Q65xhRiAJQHncFmI
	 2e1pvGhwJGRNw==
Message-ID: <sashiko-outbox-275937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 06/11] clk: meson: gxbb: enable rate setting for
 vid_pll_div
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-6-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-6-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:39:58 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBjbGs6IG1lc29uOiBneGJi
OiBDTEtfT1BTX1BBUkVOVF9FTkFCTEUgYnJlYWtzIGhkbWlfcGxsX2RjbyBhdAogIGJvb3QKLSBb
TWVkaXVtXSBjbGs6IG1lc29uOiBneGJiOiB1bnN5bmNocm9uaXplZCBISEkgTU1JTyBSTVcgcmFj
ZSB3aXRoCiAgbWVzb25fZHJtCi0tCgpjb21taXQgMGI0ZGJhNjBlZDVkMWQ3NDNkOWNhMWJjY2Yw
YTk4MDg3NmNkYTNkYQpBdXRob3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFs
aWVsLmZyPgoKY2xrOiBtZXNvbjogZ3hiYjogZW5hYmxlIHJhdGUgc2V0dGluZyBmb3IgdmlkX3Bs
bF9kaXYKClRoaXMgY29tbWl0IHN3aXRjaGVzIGd4YmJfdmlkX3BsbF9kaXYgZnJvbSByZWFkLW9u
bHkgdG8gcmVhZC13cml0ZSBjbG9jawpvcGVyYXRpb25zLCBhZGRzIGl0cyBwcmVzZXQgYml0Zmll
bGQsIGRyb3BzIENMS19TRVRfUkFURV9QQVJFTlQsIGFuZCBhZGRzCkNMS19PUFNfUEFSRU5UX0VO
QUJMRSBhbmQgQ0xLX1NFVF9SQVRFX0dBVEUuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9t
ZXNvbi9neGJiLmMgYi9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMKPiBpbmRleCAxMGZmY2JiNzJi
MmIxLi5jZDNiYzQ2MGUwNDJjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL21lc29uL2d4YmIu
Ywo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYwoKWyAuLi4gXQoKPiBAQCAtMTk3Nyw3
ICsxOTgyLDcgQEAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJfdmlkX3BsbF9kaXYgPSB7
Cj4gIAl9LAo+ICAJLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKSB7Cj4gIAkJLm5h
bWUgPSAidmlkX3BsbF9kaXYiLAo+IC0JCS5vcHMgPSAmbWVzb25fdmlkX3BsbF9kaXZfcm9fb3Bz
LAo+ICsJCS5vcHMgPSAmbWVzb25fdmlkX3BsbF9kaXZfb3BzLAoKWyAuLi4gXQoKPiBAQCAtMTk5
MCw3ICsxOTk1LDggQEAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJfdmlkX3BsbF9kaXYg
PSB7Cj4gIAkJCS5pbmRleCA9IC0xLAo+ICAJCX0sCj4gIAkJLm51bV9wYXJlbnRzID0gMSwKPiAt
CQkuZmxhZ3MgPSBDTEtfU0VUX1JBVEVfUEFSRU5UIHwgQ0xLX0dFVF9SQVRFX05PQ0FDSEUsCj4g
KwkJLmZsYWdzID0gQ0xLX0dFVF9SQVRFX05PQ0FDSEUgfCBDTEtfT1BTX1BBUkVOVF9FTkFCTEUg
fAo+ICsJCQkgQ0xLX1NFVF9SQVRFX0dBVEUsCj4gIAl9LAo+ICB9OwoKW1NldmVyaXR5OiBIaWdo
XQpEb2VzIGFkZGluZyBDTEtfT1BTX1BBUkVOVF9FTkFCTEUgaGVyZSBicmVhayBoZG1pX3BsbF9k
Y28gZHVyaW5nCmNsa19kaXNhYmxlX3VudXNlZCgpPwoKQXQgbGF0ZV9pbml0Y2FsbF9zeW5jLCBj
bGtfZGlzYWJsZV91bnVzZWRfc3VidHJlZSgpIHZpc2l0cwpneGJiX3ZpZF9wbGxfZGl2IGFuZCB1
bmNvbmRpdGlvbmFsbHkgY2FsbHMKY2xrX2NvcmVfcHJlcGFyZV9lbmFibGUoY29yZS0+cGFyZW50
KSBmb2xsb3dlZCBieQpjbGtfY29yZV9kaXNhYmxlX3VucHJlcGFyZShjb3JlLT5wYXJlbnQpLCBl
dmVuIHRob3VnaAptZXNvbl92aWRfcGxsX2Rpdl9vcHMgaGFzIG5vIGRpc2FibGUgb3BzLgoKV2hl
biBhIGJvb3Rsb2FkZXIgb3IgbWVzb25fZHJtIGRpc3BsYXkgaXMgYWN0aXZlLCBneGJiX2hkbWlf
cGxsX2RjbyBhbmQKZ3hsX2hkbWlfcGxsX2RjbyByZWx5IG9uIENMS19JR05PUkVfVU5VU0VEIHdp
dGggZW5hYmxlX2NvdW50ID09IDAuCkN5Y2xpbmcgZW5hYmxlX2NvdW50IHRocm91Z2ggMSBiYWNr
IHRvIDAgbWFrZXMgY2xrX2NvcmVfZGlzYWJsZSgpIGNhbGwKbWVzb25fY2xrX3BsbF9kaXNhYmxl
KCksIHJlc2V0dGluZyB0aGUgUExMIGFuZCBraWxsaW5nIHRoZSBkaXNwbGF5LgoKT24gYSBoZWFk
bGVzcyBib290IHdpdGggYW4gdW5jb25maWd1cmVkIGhkbWlfcGxsX2RjbywKbWVzb25fY2xrX3Bs
bF9lbmFibGUoKSBzcGlucyB1cCB0byAxMDAgbXMgaW4gbWVzb25fY2xrX3BsbF93YWl0X2xvY2so
KQp1bmRlciBlbmFibGVfbG9jayB3aXRoIGludGVycnVwdHMgb2ZmIGJlZm9yZSByZXR1cm5pbmcg
LUVJTy4gIElnbm9yaW5nCnRoYXQgZXJyb3IgdGhlbiBjYXVzZXMgdW5iYWxhbmNlZCBXQVJOKCkg
c3BsYXRzIG9uIGRpc2FibGVfdW5wcmVwYXJlLgoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiB0aGlz
IGNhdXNlIHVuc3luY2hyb25pemVkIEhISSByZWdpc3RlciB1cGRhdGVzIHRvIHJhY2Ugd2l0aCBt
ZXNvbl9kcm0/CgpneGJiLWNsa2MgdXNlcyB0aGUgc3lzY29uIHJlZ21hcCBmb3IgSEhJLCB3aGls
ZSBtZXNvbl9kcnZfYmluZF9tYXN0ZXIoKQptYXBzIHRoZSBzYW1lIHJhbmdlIGludG8gYSBzZXBh
cmF0ZSBwcml2LT5oaGkgcmVnbWFwIHdpdGggaXRzIG93biBsb2NrLgpXaXRoIENMS19PUFNfUEFS
RU5UX0VOQUJMRSwgY2xrX2Rpc2FibGVfdW51c2VkX3N1YnRyZWUoKSBjYW4gcmFjZSB3aXRoCm1l
c29uX2hkbWlfcGxsX3NldF9wYXJhbXMoKSBvbiBISElfSERNSV9QTExfQ05UTDoKCkNQVTAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIENQVTEKY2xrX2Rpc2FibGVfdW51c2VkX3N1YnRy
ZWUoKSAgICAgICAgbWVzb25faGRtaV9wbGxfc2V0X3BhcmFtcygpCiAgY2xrX2NvcmVfcHJlcGFy
ZV9lbmFibGUoLi4uKSAgICAgICAgcmVnbWFwX3VwZGF0ZV9iaXRzKHByaXYtPmhoaSwKICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEhISV9IRE1JX1BMTF9DTlRMLCAuLi4p
CiAgY2xrX2NvcmVfZGlzYWJsZV91bnByZXBhcmUoLi4uKQogICAgbWVzb25fY2xrX3BsbF9kaXNh
YmxlKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWdtYXBfcmVhZF9w
b2xsX3RpbWVvdXQoLi4uLAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
SERNSV9QTExfTE9DSywgMTAsIDApCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICA8LS0gc3BpbnMgZm9yZXZlcgoKQmVjYXVzZSBtZXNvbl9oZG1pX3BsbF9zZXRfcGFyYW1z
KCkgcG9sbHMgSERNSV9QTExfTE9DSyB3aXRoIGEgemVybwp0aW1lb3V0LCBkaXNhYmxpbmcgdGhl
IFBMTCBtaWQtc2V0dXAgaGFuZ3MgZGlzcGxheSBpbml0aWFsaXphdGlvbgppbmRlZmluaXRlbHku
CgpTd2l0Y2hpbmcgdG8gbWVzb25fdmlkX3BsbF9kaXZfb3BzIGFsc28gbGV0cyBtZXNvbl92aWRf
cGxsX2Rpdl9zZXRfcmF0ZSgpCmludGVybGVhdmUgbXVsdGktc3RlcCBISElfVklEX1BMTF9DTEtf
RElWIHVwZGF0ZXMgYWNyb3NzIHVzbGVlcF9yYW5nZSgpCmRlbGF5cyB3aXRoIG1lc29uX3ZpZF9w
bGxfc2V0KCkgaWYgYSBjb25zdW1lciBjYWxscyBjbGtfc2V0X3JhdGUoKS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTctYW1s
X3BsbF9jbG9jay12My0wLWE0YTczZDVhOGQ5YUBhbGllbC5mcj9wYXJ0PTYKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E18606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 20:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tI/LEBuf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob/Eax45
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kcT+yKMi19n2jn05m+yW0Rxxo86YJNw+/Bc9YfqtgY8=; b=tI/LEBufbAu3LjL0Fr75LJdbeM
	C0CUprEoUuevrqXFLizoTvKoPOByJJgPd97lDf/5UG2iuMAmVgkk/J9vs1afcrvbWD2tJGOsDWrHm
	fOcczbV+00guAHr88ScCyzkeZOIuMzBXjUD1MzK0YWdgxrPVKnaAyz+Gb1KVMS2vY+U77qAkxlyR2
	DGImpTGlFBfxssDdTfYJCmEr9sh0KBATTJ/vhvSz6vel3pVJR1+zBYD6xptB20PVx4pDeF0aOY7ie
	irZEwenKptjlJrk69A+SzyAGUjvVtpvTe8ue3kf4qLVZfbgf+fMDejL0mkY+A5BAmv9+hFD0VWjJh
	ljUOpf1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU6N-00000003dfO-346h;
	Sat, 12 Dec 2026 20:53:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU6M-00000003dfG-32KY
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 20:53:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DBB66022B;
	Sat, 12 Dec 2026 20:53:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD321F00936;
	Sat, 12 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108833;
	bh=OwXfo6Z6mRK9KiXBT4ZeXP0mIHL3avnZqnIkOBWrq5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ob/Eax45DH8GYg9yTvJ/jx2quLGWy4r9VbRhY37kyuyG5GYXoII/EsILqKHcJ+o7K
	 iXcGEkOvOgyilHrZEnptZlvY0GACVuelLMDgkVJ73MUsyv5q8GMLox2r5NaxlaZfZ1
	 m18SRzaqkIO2aSR+53goJryH8596bhqnj2Xuflc1Uh/VZk4Nb/rNkIhx8kJOVddCQs
	 bkqyrIruZw0UIoVhlSj713sCfSf7YT/HAnyEaJYO8Z7e5+JEJmZprMfgTRZzmxtocV
	 0Z5CZeRdpJzIbaUbcKprKiW1FpxjdnUJKQiLEf7WLjYij/c7qdnhlyEHl3ud3RXEZ1
	 A3wxYLFSErKdg==
Message-ID: <sashiko-outbox-266002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display:
 amlogic,meson-vpu: add clocks and clock-names
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:53:53 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBk
aXNwbGF5OiBtZXNvbi12cHU6IG1ha2luZyBjbG9ja3MgcmVxdWlyZWQKICBicmVha3MgRFQgQUJJ
Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IGRpc3BsYXk6IG1lc29uLXZwdTogZXhwb3NlcyAyMSBp
bnRlcm5hbCBjbGtjCiAgc3RhZ2VzIGluIERUIEFCSQotLQoKY29tbWl0IGVkY2JkZjVhMzNmNmUz
MTJmNDE5M2EzYjAzODkzYjM1N2RhMWMxOGQKQXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgt
a2VybmVsLWRldkBhbGllbC5mcj4KCmR0LWJpbmRpbmdzOiBkaXNwbGF5OiBhbWxvZ2ljLG1lc29u
LXZwdTogYWRkIGNsb2NrcyBhbmQgY2xvY2stbmFtZXMKClRoaXMgY29tbWl0IGFkZHMgY2xvY2tz
IGFuZCBjbG9jay1uYW1lcyBwcm9wZXJ0aWVzIGRlc2NyaWJpbmcgMjUgdmlkZW8KY2xvY2sgdHJl
ZSBlbnRyaWVzIHRvIHRoZSBBbWxvZ2ljIE1lc29uIFZQVSBiaW5kaW5nIGFuZCBtYXJrcyBib3Ro
CnByb3BlcnRpZXMgYXMgcmVxdWlyZWQuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9hbWxvZ2ljLG1lc29uLXZwdS55YW1sIGIvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvYW1sb2dpYyxtZXNvbi12cHUueWFt
bAo+IGluZGV4IDNhZTQ1ZGI4NWVhNzkuLjk4Zjk1NWIyYTlkYzkgMTAwNjQ0Cj4gLS0tIGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvYW1sb2dpYyxtZXNvbi12cHUu
eWFtbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L2Ft
bG9naWMsbWVzb24tdnB1LnlhbWwKPiBAQCAtNzQsNiArNzQsMzcgQEAgcHJvcGVydGllczoKPiAg
ICAgICAgLSBjb25zdDogdnB1Cj4gICAgICAgIC0gY29uc3Q6IGhoaQo+ICAKPiArICBjbG9ja3M6
Cj4gKyAgICBtYXhJdGVtczogMjUKPiArCj4gKyAgY2xvY2stbmFtZXM6Cj4gKyAgICBpdGVtczoK
PiArICAgICAgLSBjb25zdDogdmNsa19zZWwKPiArICAgICAgLSBjb25zdDogdmNsa19kaXYKPiAr
ICAgICAgLSBjb25zdDogdmNsa19kaXYxCj4gKyAgICAgIC0gY29uc3Q6IHZjbGtfZGl2Mgo+ICsg
ICAgICAtIGNvbnN0OiB2Y2xrX2RpdjQKPiArICAgICAgLSBjb25zdDogdmNsa19kaXY2Cj4gKyAg
ICAgIC0gY29uc3Q6IHZjbGtfZGl2MTIKPiArICAgICAgLSBjb25zdDogdmNsazJfc2VsCj4gKyAg
ICAgIC0gY29uc3Q6IHZjbGsyX2Rpdgo+ICsgICAgICAtIGNvbnN0OiB2Y2xrMl9kaXYxCj4gKyAg
ICAgIC0gY29uc3Q6IGN0c19lbmNpX3NlbAo+ICsgICAgICAtIGNvbnN0OiBjdHNfZW5jcF9zZWwK
PiArICAgICAgLSBjb25zdDogY3RzX3ZkYWNfc2VsCj4gKyAgICAgIC0gY29uc3Q6IGhkbWlfdHhf
c2VsCj4gKyAgICAgIC0gY29uc3Q6IGN0c19lbmNpCj4gKyAgICAgIC0gY29uc3Q6IGN0c19lbmNw
Cj4gKyAgICAgIC0gY29uc3Q6IGN0c192ZGFjCj4gKyAgICAgIC0gY29uc3Q6IGhkbWlfdHgKPiAr
ICAgICAgLSBjb25zdDogaGRtaV9wbGxfZGNvCj4gKyAgICAgIC0gY29uc3Q6IGhkbWlfcGxsX29k
Cj4gKyAgICAgIC0gY29uc3Q6IGhkbWlfcGxsX29kMgo+ICsgICAgICAtIGNvbnN0OiBoZG1pX3Bs
bAo+ICsgICAgICAtIGNvbnN0OiB2aWRfcGxsCj4gKyAgICAgIC0gY29uc3Q6IHZpZF9wbGxfc2Vs
Cj4gKyAgICAgIC0gY29uc3Q6IHZpZF9wbGxfZGl2Cj4gKwo+ICAgIGludGVycnVwdHM6Cj4gICAg
ICBtYXhJdGVtczogMQoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB0aGUgVlBVIGJpbmRpbmcg
ZXhwb3NlIDIxIGludGVybmFsIEhISSBjbG9jay1jb250cm9sbGVyIHN0YWdlcyBpbgpjbG9ja3Mg
YW5kIGNsb2NrLW5hbWVzPwoKT25seSBmb3VyIG9mIHRoZSAyNSBlbnRyaWVzIChjdHNfZW5jaSwg
Y3RzX2VuY3AsIGN0c192ZGFjLCBoZG1pX3R4KSBhcmUKbGVhZiBnYXRlcyBsZWF2aW5nIHRoZSBj
bG9jayBjb250cm9sbGVyIHRvd2FyZCB0aGUgZGlzcGxheSBwaXBlbGluZS4gIFRoZQpyZW1haW5p
bmcgMjEgYXJlIGludGVybmFsIGFuY2VzdG9yIHN0YWdlcyBpbnNpZGUgY2xrYzogdGhlIHNlcXVl
bnRpYWwgSERNSQpQTEwgc3RhZ2VzLCB0aGUgdmlkX3BsbCBjaGFpbiwgaW50ZXJtZWRpYXRlIHZj
bGsvdmNsazIgbXV4ZXMgYW5kIGRpdmlkZXJzLAphbmQgdGhlIHNvbGUgcGFyZW50IG11eGVzIG9m
IHRob3NlIGZvdXIgbGVhZiBnYXRlcy4KCkxpc3RpbmcgaW50ZXJuYWwgc3RhZ2VzIGluIGEgY29u
c3VtZXIgYmluZGluZyBmcmVlemVzIGRyaXZlciB3b3JrYXJvdW5kcwppbnRvIHRoZSBEVCBBQkkg
YW5kIGNvdXBsZXMgaXQgdG8gU29DLWludGVybmFsIGNsb2NrIHRvcG9sb2d5IChmb3IKZXhhbXBs
ZSwgZzEyYV92aWRfcGxsX2RpdiBpbiBkcml2ZXJzL2Nsay9tZXNvbi9nMTJhLmMgaXMgcmVhZC1v
bmx5KS4KCkV4cG9zaW5nIHZjbGsyX3NlbCwgdmNsazJfZGl2LCBhbmQgdmNsazJfZGl2MSBhbHNv
IGNyZWF0ZXMgc2hhcmVkCm93bmVyc2hpcCBjb25mbGljdHMgd2l0aCBtaXBpX2RzaSBpbiBtZXNv
bi1nMTItY29tbW9uLmR0c2ksIHdoaWNoIGNvbnN1bWVzCm9ubHkgbGVhZiBjbG9ja3MgYW5kIHNl
dHMgaW50ZXJuYWwgbXV4ZXMgdmlhIGFzc2lnbmVkLWNsb2Nrcy4KClJhdGUgcHJvcGFnYXRpb24g
YW5kIHBhcmVudCBzZWxlY3Rpb24gYWNyb3NzIGludGVybmFsIHN0YWdlcyBiZWxvbmcgaW4gdGhl
CmNsb2NrIGNvbnRyb2xsZXIgZHJpdmVyLCB3aXRoIERUIGxpc3Rpbmcgb25seSB0aGUgcGh5c2lj
YWwgVlBVIGlucHV0CmNsb2Nrcy4KCj4gQEAgLTEwOSw2ICsxNDAsOCBAQCBwcm9wZXJ0aWVzOgo+
ICByZXF1aXJlZDoKPiAgICAtIGNvbXBhdGlibGUKPiAgICAtIHJlZwo+ICsgIC0gY2xvY2tzCj4g
KyAgLSBjbG9jay1uYW1lcwo+ICAgIC0gaW50ZXJydXB0cwo+ICAgIC0gcG9ydEAwCj4gICAgLSBw
b3J0QDEKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGFkZGluZyBjbG9ja3MgYW5kIGNsb2NrLW5h
bWVzIHRvIHJlcXVpcmVkIGJyZWFrIERUIEFCSSBiYWNrd2FyZHMKY29tcGF0aWJpbGl0eSBmb3Ig
ZXhpc3RpbmcgY29tcGF0aWJsZXM/CgpEZXBsb3llZCBEVEJzIGFuZCB0aGUgZXhpc3RpbmcgaW4t
dHJlZSBWUFUgbm9kZXMgaW4gbWVzb24tZ3guZHRzaSBhbmQKbWVzb24tZzEyLWNvbW1vbi5kdHNp
IG9taXQgYm90aCBwcm9wZXJ0aWVzLCBzbyBtYXJraW5nIHRoZW0gcmVxdWlyZWQKaW52YWxpZGF0
ZXMgZXhpc3RpbmcgZGV2aWNlIHRyZWVzIGFuZCBmYWlscyBkdGJzX2NoZWNrLiAgTmV3bHkgYWRk
ZWQKcHJvcGVydGllcyBvbiBleGlzdGluZyBjb21wYXRpYmxlcyBzaG91bGQgcmVtYWluIG9wdGlv
bmFsLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIxMi1hbWxfcGxsX2Nsb2NrLXYyLTAtZTIzYjYwZThhM2Q4QGFsaWVsLmZyP3Bh
cnQ9MTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9n
aWMK

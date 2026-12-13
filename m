Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87C1606A68A
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WeNmBBwz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW9dSkzA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BTShJ+ijtPEUKGhQmRU7gSKx4BZizCPB+3BogGroUsw=; b=WeNmBBwz2w0LYNJxCbfD3gGYMa
	fjPBjES2IsnOA850vYrKa8OXBOmFNi6C2vvFwLb7ELOc7qYpUjtPbO1cxpHSadWXV0mpxD/4q8TX1
	hy3VVgPWGjqNXmvNalAHPWa6pXHbaEEXLry7iw+BsvJ49p3KfbXba3O9EOOtnfmx2W6jcHxJgBOSh
	PmYIDeQBzE7ZT/0N/Vk0r384kJkSR9SgsVJumbSInktXUBT7KzUy17KR3VmitOzsvvFEc7rWjJO3S
	rmqup3dT+Q7giNP9FPLLzBgjg5Nlme+hpmA3dg9IDWJv8+YtbyUZprOlLdEC/xWPAvJpEdduZZNjp
	jSx+dThA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgc3-00000004ZEi-0zZI;
	Sun, 13 Dec 2026 10:15:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgc2-00000004ZEO-2gVN;
	Sun, 13 Dec 2026 10:15:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BD8AF60EEB;
	Sun, 13 Dec 2026 10:15:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18531F00936;
	Sun, 13 Dec 2026 10:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156925;
	bh=8foO2RX54TDb6fE4I0V4BrRbx/uIEQ0fP/Icql0jS/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YW9dSkzAKM2iXJqYWzJtH3SO6Z96s8tuDd4xUTLAuN19WLP6okZpia2vCef9yg0+w
	 U4/26EDlzc9yMnBFwKxCKunrm16EJq2AOVEEJALob+ucQpW1xo+cZzE4/FYyeFFPsk
	 oXEQuwGRQoEJu4O3Gz/JfPdBoIbBD3+o9wsHRdzlp/1L7lTxTQ6q6SBniSlOyt5cpG
	 qJrf7xcJEqifGSkCHj3er3ZQkeWCD5FrI3FOIO6rPkARyqEnWAMgR9rzUiS7pblUci
	 ymMu0c/0zeJgiM1k/PHI6mak3MO7rHmwAucQetc9wM49IpHowFj9LDbY9rIcQc5dYN
	 bteEjpx9XfzEA==
Message-ID: <sashiko-outbox-266618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX
 PHY
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-6-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-6-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:15:24 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogYW1sb2dpYyx0Ny1oZG1pLXR4LXBoeSBvbWl0cyByZXNldHMgZm9yCiAgUkVTRVRfSERNSVRY
UEhZCi0tCgpjb21taXQgMTYxY2NmNjkwNWZjMWNmYTA3ZjNlMGY5MzA4OWQxNmMwODY3YzhlMgpB
dXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6
IGFkZCB0aGUgQW1sb2dpYyBUNyBIRE1JIFRYIFBIWQoKVGhpcyBjb21taXQgYWRkcyBhIERldmlj
ZSBUcmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgQW1sb2dpYyBUNyBIRE1JIFRYClBIWSBhcyBh
IHN0YW5kYWxvbmUgZGV2aWNlIG5vZGUuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvcGh5L2FtbG9naWMsdDctaGRtaS10eC1waHkueWFtbCBiL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvYW1sb2dpYyx0Ny1oZG1pLXR4LXBoeS55
YW1sCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi44ZmUyN2Ix
YjMxZDljCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9waHkvYW1sb2dpYyx0Ny1oZG1pLXR4LXBoeS55YW1sCj4gQEAgLTAsMCArMSwzOSBA
QAoKWyAuLi4gXQoKPiArcHJvcGVydGllczoKPiArICBjb21wYXRpYmxlOgo+ICsgICAgY29uc3Q6
IGFtbG9naWMsdDctaGRtaS10eC1waHkKPiArCj4gKyAgcmVnOgo+ICsgICAgbWF4SXRlbXM6IDEK
PiArCj4gKyAgIiNwaHktY2VsbHMiOgo+ICsgICAgY29uc3Q6IDAKPiArCj4gK3JlcXVpcmVkOgo+
ICsgIC0gY29tcGF0aWJsZQo+ICsgIC0gcmVnCj4gKyAgLSAiI3BoeS1jZWxscyIKPiArCj4gK2Fk
ZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZQoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB0aGlz
IGJpbmRpbmcgaW5jbHVkZSBhIHJlc2V0cyBwcm9wZXJ0eSBmb3IgUkVTRVRfSERNSVRYUEhZPwoK
YXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDctcmVzZXQuaCBkZWZpbmVzIFJF
U0VUX0hETUlUWFBIWQphbG9uZ3NpZGUgUkVTRVRfSERNSVRYX0NBUEIzIGFuZCBSRVNFVF9IRE1J
VFgsIGFuZCBvbiBlYXJsaWVyIEFtbG9naWMgU29DcwptZXNvbl9kd19oZG1pX2luaXQoKSBwdWxz
ZXMgdGhlIGhkbWl0eF9waHkgcmVzZXQgbGluZSBpbiBhZGRpdGlvbiB0byB0aGUKaW50ZXJuYWwg
UEhZIHNvZnQgcmVzZXQgYml0LgoKQmVjYXVzZSBhZGRpdGlvbmFsUHJvcGVydGllcyBpcyBmYWxz
ZSwgVDcgZGV2aWNldHJlZXMgY2Fubm90IHN1cHBseQpSRVNFVF9IRE1JVFhQSFkgdG8gdGhpcyBu
b2RlIHdpdGhvdXQgZmFpbGluZyBkdF9iaW5kaW5nX2NoZWNrLiAgT25jZSB0aGUKYmluZGluZyBp
cyBtZXJnZWQsIHJlcXVpcmluZyB0aGUgcmVzZXQgbGF0ZXIgZm9yIGNvbGQgYm9vdCBvcgpzdXNw
ZW5kL3Jlc3VtZSByZWNvdmVyeSB3b3VsZCBicmVhayBjb21wYXRpYmlsaXR5IHdpdGggZXhpc3Rp
bmcgRFRCcy4KCklmIFJFU0VUX0hETUlUWFBIWSBiZWxvbmdzIG9uIHRoaXMgUEhZIHJhdGhlciB0
aGFuIHRoZSBUNyBIRE1JIFRYCmNvbnRyb2xsZXIgbm9kZSwgaXQgc2hvdWxkIGJlIGRlc2NyaWJl
ZCBoZXJlIGJlZm9yZSBsb2NraW5nIGRvd24gdGhlIERUCkFCSS4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMxMDA0MjEuOTA3
Nzk5LTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTUKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFt
bG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

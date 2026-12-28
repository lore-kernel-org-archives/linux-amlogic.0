Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8552D606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 17:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nU9yBuML;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQlu52fP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yMS/SU5fn6Md0/NtJk0DXTqVrPt9pkskI2yN9lCPzj0=; b=nU9yBuMLPTxlFPA3cEWn5B2qrm
	4tCJYQ/nIZkQrLurtatprmWnXjWs5f700k6Ih5reYqO39umkITK0ZI5Js++ff0eeoqQKBglEfcsAT
	eejjyJA8ubDO0VYJvMUEP6Abq51E9/G14dmGvgsyppOk3GMRHPVpG31OuoGvnvL5VlxdNnEuca2UE
	cBUiQldK+9fTA7ei4RJmf3Fxn3DZwHENNtJGiJJeOwxxlAGxcdZ2QzKLrjtNeutDjE+/F5lv4+qk/
	QEdAIyKJlmjg6YR7hwjhPpLfkKa2Zc+6EaFN6B174uwfpTGPtiy1IfBxaMslJO/IpcFvaLnqM7ym9
	YnZ6+haw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEr7-00000002gUU-4BXD;
	Mon, 28 Dec 2026 17:49:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEr4-00000002gU8-2Vfx;
	Mon, 28 Dec 2026 17:49:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFDE843927;
	Mon, 28 Dec 2026 17:49:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328FE1F000DC;
	Mon, 28 Dec 2026 17:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480193;
	bh=+3I6Ja4xCHEBWlg1BiiqT3x8pYLJuWNARMHhx6vHD8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MQlu52fPZ4A2c0qNV+JbjPbLtl6Tcy1PYMLxCbQBk6zndjoqrxF79jE0oP4NyECXf
	 Zi1BCgzNL2dJgkwX2XCkInCdsTuS9VsqT4Ul6iXN+M/ZEJNBu1697+bSOXq1xusKDL
	 087xk8hnlR5cENzz59tKi+eGOdu349c6YX87yxS9fb8lSnzGWq5o4h21P5IPnYpaxG
	 mcvOfAHdsPQAsxxBb1VxuOy790z0lHPuQXSPtGpHvp3Gliqh671TCSocfZTMdBEM6h
	 BsfKZ8vCUlZyBkexSTvM7hHviMwTjRxedemLxH4wpNMpC/+8w0puKVSoCoUSaWYV9/
	 mvqHRb05RipCQ==
Message-ID: <sashiko-outbox-290692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/11] drm/meson: dw-hdmi: Use the generic PHY
 framework for the HDMI TX PHY
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-8-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-8-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:49:52 +0000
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21lc29uOiBjb21taXQg
bWVzc2FnZSBjbGFpbXMgbmFtZWQgaGRtaSBQSFkgbG9va3VwIGluc3RlYWQKICBvZiB1bm5hbWVk
Ci0tCgpjb21taXQgOGQwODcyODI1YjRjMmRjMmMwOWUyZDYwZTFhMmE2MTQyZGRjZDViNApBdXRo
b3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoKZHJtL21lc29u
OiBkdy1oZG1pOiBVc2UgdGhlIGdlbmVyaWMgUEhZIGZyYW1ld29yayBmb3IgdGhlIEhETUkgVFgg
UEhZCgpUaGlzIGNvbW1pdCBjb252ZXJ0cyBtZXNvbl9kd19oZG1pIHRvIHVzZSB0aGUgZ2VuZXJp
YyBQSFkgZnJhbWV3b3JrIGZvciB0aGUKSERNSSBUWCBQSFksIHdpdGggYSBsZWdhY3kgZmFsbGJh
Y2sgd2hlbiB0aGUgZGV2aWNlIHRyZWUgb21pdHMgInBoeXMiLCBhbmQKYWRqdXN0cyBzdXNwZW5k
L3Jlc3VtZSBvcmRlcmluZyBmb3IgdGhlIFBIWSBsaWZlY3ljbGUuCgo+IFRoZSAiaGRtaSIgUEhZ
IGlzIGxvb2tlZCB1cCB0aHJvdWdoIHRoZSAicGh5cyIgcHJvcGVydHkgb2YgdGhlIEhETUkgVFgK
PiBub2RlLgoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSAiaGRtaSIgd29yZGluZyBoZXJlIGFjY3Vy
YXRlPyAgUXVvdGluZyAiaGRtaSIgc3VnZ2VzdHMgYSBuYW1lZApwaHktbmFtZXMgbG9va3VwLCB3
aGVyZWFzIG1lc29uX2R3X2hkbWlfYmluZCgpIHBhc3NlcyBOVUxMIHRvCmRldm1fcGh5X29wdGlv
bmFsX2dldCgpIGFuZCB0aGUgRFQgYmluZGluZyBkZWZpbmVzIGEgc2luZ2xlIHVubmFtZWQKcGh5
cyBlbnRyeSB3aXRoIG5vIHBoeS1uYW1lcyBwcm9wZXJ0eS4KCkRyb3BwaW5nIHRoZSBxdW90ZXMg
YXJvdW5kIGhkbWksIG9yIGNsYXJpZnlpbmcgdGhhdCBhbiB1bm5hbWVkIFBIWSBpcwpsb29rZWQg
dXAgdmlhIHBoeXMsIHdvdWxkIG1hdGNoIHRoZSBjb2RlIGFuZCBiaW5kaW5nLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyOC1t
ZXNvbi1kcm0tY3JlYXRlLWhkbWl0eC1waHktdjctMC02OWNhYjMzMWMyOGNAYWxpZWwuZnI/cGFy
dD04CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2lj
Cg==

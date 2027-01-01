Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08428606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 14:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1kYo9Ko;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtU5RW3R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0NNdWxZ4PCW/MorbTi9VGoFHne1Xm/0ZiFvpWVwLoVM=; b=f1kYo9KoFTxSlzoLpQvARYHGDb
	B9XVqiJnEE304bl5JmKKZGnIDHlFFIaNvOXCt/LETXvIFcEtJpfFTx7t0cAqX+ED2v0XEMfByuELS
	bEQ8nja6LJc/UH8zhC/v/KCeIR24SsBqhJFyvsVj7LGNPcv7wMtecnc1hSby8obVNiJqQvcbrX0lF
	hzz9JYBM9S4XLcG7zwZ15D83R/xM4vChkSaHrPAzsPjLLY2V45sFMXUsloNCVGDNeblf+VOzjyATu
	S5GoN3H66DTp/am6kNlqfeUHU6VqCQx33t9aNRemnWNQrjzaJD7GNZh/jtYjIZLI6ICnPEuurvhaT
	bI4XZpvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdC9-00000001YFG-30lw;
	Fri, 01 Jan 2027 14:01:25 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdC6-00000001YEg-2Tz5
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 14:01:23 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5629376f8f.3
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 06:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812081; x=1799416881; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
        b=XtU5RW3RqcP5fCYa8StyKlXCPxYIC1CbbMnF0zESInjXuto3na8/oJCLhGPYSrWJ0g
         KiPHUwC05hxApNuWBbkVraCeHrf/ObWlWHnsYFv0HhsyHxuS0kdSYPsVXWoEPWUGuxqj
         ADA9vkQ5DQEF9MejVmZRbLtvBhOjxAmsd02OjvG9/jQW55dtjEzLp4SjWTCkkvmErYZx
         RLR21vI7tcNcZyZ1dCjBrefwWC69SsedSaqjwml2UL59v1gslS6+uASfa/MWuGNv7ug1
         KJsxXGDCf1UFB1riIUumk9O06TJ+lKQ716IFMCx/pAfUHk7FDJj5r2FRw1raMpb3sQmP
         UW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812081; x=1799416881;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
        b=2WPD6AsPhuF1HpSTdB/pW+whPQ4EpRBVKry2gCYZzH3B3laOj6mazz0pYqX87fHYf1
         XsUkaWStfwKkd1kaCPS3b9zo++SbzP42tL9ZC0pz5q12IkPL3+Gdp3ZJLL+tZVET8t2u
         wP/hIuEtmSrZbvf3fzqGDq+EujqjfEbyddlcLWChnTavzmnRVG3yrc95EMUPfhmbNaEy
         Xj3Ptqj6z/+w75SwupDjTyP7K1OhvlQW/GiUGpa2UbZJBEeJoX9NTVRTh8Vqz7dkKbAZ
         JDZndWsqW05mVZBmtjUQQE2wVcIp225xHk7/YcXxT0M0cpyd1nCRQH38hje7zHCQP1jB
         yDzw==
X-Forwarded-Encrypted: i=1; AL+hErHM6L/I4rvQX5jf01IpZeGnBDikGztlYYsbtHaSlA1BG/1Jzks4QYx//lgU4PXbALL2BRnC54aIM51TN85j@lists.infradead.org
X-Gm-Message-State: AB4q+uFcJQVoI5VRbRIGu+WWdIU5vTzXpbSDNKU1dfdTmmA0bXWIsxdC
	27QfIH5By3aBeWWHdvj+wxhxymoyljZSdkk+3lJGJ2ta+PeqmBAaLbR/6Q5QXhCUAFo=
X-Gm-Gg: AZFdTZcAih72NOu+wS2GmeWwU5SIu+bivCTSIfXgRQREaXBiyGyDxztNl/9uQ3tyL8w
	zH+0B9RxgrwC+QmV4Px1+FSaNQSKwwfXk6s5mgS6GzQETzEuKQTFXpCTANuYh7HpHhnpn1t6aFg
	TCFljEuoG1SW1tfOGSwnA5tFFnV8b3sAWRcmoptBTca5i4zIIGj2azZhjcMizM3VsrRFhR5tGNF
	udNkHP+0siHA8fPec+zyZU/ZrxQQXLjJXkuL42mqht0zrjoBEXnmkuf4I6Q9ov6c1ox8kCX8PjZ
	TiUB23fQpN4dYjZHfFYJ+4HMuoJwfQReslHeyOeuyezQ50Zy448RMzz+oHjhxerhJLOV1nGI+si
	UWfPCzc+CXVQjHAHHJ93+0mVLRhsKr72381MnnGxgyWH4WYUPQS68MVusTuK5mLCUkPpZgX7lN+
	3nL/evkw0br/E7WkgNlFqucVz9QeVPEyKB/So+viwVBf21UcEp4j+/MsHB3eMNRwieCb+UdQJuN
	fr0nwXmucmCZ3/zHTlTT+uwcusxtZpF8t651OvoNUHBBrBSu8G8b++ewahJBaqjph2ijerSZ/Ke
	yDE82zyfcHx77ygUWrKL+NiwZ7WJB9FFjaXAMED1i/G/Yl1+F0OR/v/LlQUnfVCyb4omGrQ+2TD
	6XWyvP1TwLLXadqNFxCc=
X-Received: by 2002:a05:6000:2404:b0:4f1:5768:141c with SMTP id ffacd0b85a97d-4f15768162dmr38881760f8f.25.1798812080635;
        Fri, 01 Jan 2027 06:01:20 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm83919046f8f.44.2027.01.01.06.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:01:20 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: doruk@0sec.ai
Cc: nicolas@ndufresne.ca,
	error27@gmail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: fix use-after-free of in-use frames in codec_vp9_rm_noshow_frame()
Date: Fri,  1 Jan 2027 15:01:01 +0100
Message-ID: <20270101140101.955-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101130328.939-1-sancelot88@gmail.com>
References: <20270101130328.939-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_060122_638947_544A6360 
X-CRM114-Status: UNSURE (   9.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRG9ydWssCgpBIGNvcnJlY3Rpb24gdG8gbXkgcHJldmlvdXMgbWFpbC4gSSB3cm90ZSB0aGF0
IHdpdGggbXkgbG9jYWwKc2hvd19leGlzdGluZ19mcmFtZSBmaXgsIG9uIHRvcCBvZiB2MiBhbmQg
dGhlIGNoYW5nZSBJIHN1Z2dlc3RlZCwgYWxsIDYwMApwaWN0dXJlcyBvZiB0aGUgY2xpcCBhcmUg
Yml0LWV4YWN0LiBUaGF0IGlzIG5vdCB0cnVlIGluIGV2ZXJ5IHJ1bjogSSByZXBlYXRlZAppdCBt
b3JlIG9mdGVuIHNpbmNlLCBhbmQgYWJvdXQgNCBydW5zIGluIDEwIGFyZSBub3QgZXhhY3QuIEEg
cGljdHVyZSBpcyBsb3N0LAphbmQgdGhlIG5leHQgb25lcyBhcmUgd3JvbmcgdXAgdG8gdGhlIG5l
eHQga2V5IGZyYW1lLiBTb21ldGltZXMgZGVjb2RpbmcKc3RhbGxzLgoKU28gZmFyIEkgb25seSBz
ZWUgdGhpcyBvbiB0aGF0IGNsaXAsIHdoaWNoIGhhcyAyNzkgc2hvd19leGlzdGluZ19mcmFtZS4g
SW4gbW9zdApvZiB0aGUgYmFkIHJ1bnMgSSByZWNvcmRlZCwgdGhlIGZpcm13YXJlIG5ldmVyIHJl
cG9ydHMgdGhlIGhlYWRlciB0aGF0IGZvbGxvd3MKYSBzaG93X2V4aXN0aW5nX2ZyYW1lLiBJIHN1
c3BlY3QgbXkgb3duIGZpeCwgd2hpY2ggaXMgbm90IHBvc3RlZCwgYnV0IEkgaGF2ZQpub3QgZm91
bmQgdGhlIGNhdXNlIHlldC4KClRoZSByZXN1bHRzIGFib3V0IHlvdXIgcGF0Y2ggZG8gbm90IGNo
YW5nZTogaXQgc3RvcHMgdGhlIGJhZCBmcmVlcywgYW5kCmZyZWVpbmcgZXZlcnkgdW51c2VkIGhp
ZGRlbiBmcmFtZSByZW1vdmVzIHRoZSBzdGFsbCBJIHNhdyB3aXRoIHYyIGluIEtvZGkuCgpUaGlz
IHRleHQgd2FzIHdyaXR0ZW4gd2l0aCBhbiBBSSBhc3Npc3RhbnQgKENsYXVkZSBDb2RlKS4KClN0
w6lwaGFuZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
bGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1s
b2dpYwo=

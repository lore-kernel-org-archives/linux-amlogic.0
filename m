Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124A2606A325
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i97F5vam;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WG8Au4nn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g3bV6dijyQ569Pn80wO9JF4tYBoZfbPQLyJrVQTJphM=; b=i97F5vamtBvxZ7GcCVBws1/bw/
	EZNMkkPyB9XUkwR3HouPaYBBuppLYJfwmlIT0FjRRvRN2fBSwc8JgL+lfGHetR2HRSu7tpB80ksTG
	Up52oG1+An5+GenidBU6nFpZReQ6TwizmOX8mPe71U1F/n9co8M3GYUZ5aspVmyAnap19NLsvcjZ7
	LXWKb+A7XoLn3JDOe28RufK8iFXJa1+sqp6KS1yjpev2f5rE6iav4wlCV96xauACuQrcJinFpaE8V
	u5LByC096PhEAmpKt4CiFVBToOfW1afcjhNMylGuKZgqN0OWbMC7fNlWVdOX2e4CQD40OIQwCLZv9
	MNOZsF/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1js-00000000zjo-1KsK;
	Fri, 11 Dec 2026 14:36:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1jm-00000000zgZ-3KjU
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 14:36:46 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUBU3513016
	for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 14:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
	1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
	rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
	cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
	hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
	BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
	VQAF8g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbnha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso9299425ad.1
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999801; cv=none;
        d=google.com; s=arc-20260327;
        b=ikiVIC5vNK4Kc5RHfyMXrmpJg+wCrFaZ1Y7S3FKarNVrPairj/PnvL6TnKjwAd4JWS
         PxVpbu7Hj0c608fDIJZPQ3mrVmjJdaQUN9iwzM5MiNVWQxihkVHpMu9mGqLKK//7wgDQ
         gUEDRrWlQXhKd7X0OlE1ADXJ0vkiP+8286zVKyJi0+DgdBlCxG9DHW9YyiuIpLpySJWa
         o0yCyqlSDvhdhJWCamX2hkzp3lvwqJEWrTuQvZ6WmGmOK+MfaAiq0IkaXN/WPCRbcsFq
         UTGOAnQqPowW/TVw869mODpUWWJ3c/o/GlVBu7pH4kUrd6cjCwbvP3GgJqgzwwaoT/0V
         hOtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        fh=nHEK+HU0I6ljkKhgZh0Jy3MxNWQPYttNZ8PxLrDZF5s=;
        b=bsq/T9+lgXkO5Gcbm8REz0OU9Y4U54HAJ1e7n2tlMf6M0JmLSgXjuN7GevloPWskus
         MgHm7MQctz6KqkYTk9In72UDK972XyoWFyaWh6qv7/LCbold9um8bhTULAl49Cwa/25S
         JTkMzAsKw/la+7Ywo9/+o6DuDZ98WEXtW1TT4XkxAcqWqxhI89rpltWh9Ily6tD3qiJO
         I27lc0U23799ScBH693Lol9eac8jVqnNFSQ4Scr1j89Izzzcclxlb1SM03MFd01fZiYo
         QMO6p55gMw8vp8MdN85dt9NiNkEScKrF/87/BKO4173xGzh6s/K8rc5uiAfjggbGkJ9V
         N5eA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999801; x=1797604601; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=WG8Au4nnfxKTwCFf5jI9MAja1bNnbo5q+WqJ6Dae52HsWdP6A0RsJWyKs36JyqwyTg
         V+4Jkb1kqixX1ffrpmyXhmKHlXY5BB6bEIas6YKzXjaiDS2ktkTY73fh4km8Pa99ss5/
         OmZIm5Ggh8pvkZ622l9/ZGOhEFxKvsSdbBvSWlSqxg/G0w2w8O9NT921p/WZ0R6dCFb9
         zLRmEOf94SOFwuGa8tJqvbo2U/EjxFnFmi3WZD+k+vJV9/reYp7HOfR5iTjf802w4lRN
         r5wKMBAkU46K1bi6yd+nLQYclrcTorSHgAhkdhU4oXoSfb0pi1Koz3tdkl/2NlVVVzEH
         uSVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999801; x=1797604601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=nWhxQysJwpMc4cHamZelMUpx1hIb5RM2Wsy8PSd6dlx2fLUu192QLzAJeJ2tO92t5A
         b2bokmckKyMZFQdz9huUhlbQ4/cDo6hj3x0SO0Gbjjk4Bn13IWsGjoyLavkidod9gYPm
         +wNrkZqiggs9AAccU1/uh/WOFTq/J3m4EhyJ2rgdxq/uLFu796Mz3GN8pzo+FpJLP+Ba
         BNoXKZFuodatl5qzUF/c7oaRCTARhqCHk/LgqCQC1BFlsQVkya+luFyAaArYH4AZo6GK
         QS1Pk6b6QCJlqLKRQo9612HldljXQTnMhThFNhVCwJvQge9cspS8eOcZHPJBF6TUg4KK
         cMBg==
X-Forwarded-Encrypted: i=1; AL+hErEPSSQWJxMX31pCnN8u4wXTWdPIGUN+nPFdaXVG+d1Y3KnlxezXoxkcC7zKmw2UjLZbXroMLPupCf03QUM0@lists.infradead.org
X-Gm-Message-State: AB4q+uE12uh4lbB7CDy5jZ36i8ykH225FM6HtJvsCD2tlkgartTk3FPJ
	ddCSy5DdAKA5odsAIwJ56Xds9mKqlUFIdhsmRsHvgo+EjBw9rkO8gCXo+4O0LpYXdBsPbSgesK/
	WL06xGssg8fMKl/id1Uka9WuYLoUCnYZW7UwlJuK9nJMQfqDLLiolu/nYrw/6HwC1RJoEryekaf
	9SXtNKSIPrexLU23yEG8KRq+QkgMgkpIGddy4pIlNr5nclrRYX
X-Gm-Gg: AZFdTZd0QSQdq0itej6DlMlSgr54gicvnUNv6d8/VnJqf8AJaM4xHndkX2fkY7Ug4KT
	LvvDrP1/uDUom5tjkPSi2mwom/9V36oizczRTn1+0V+0mEg+4ei24i1TiwlykhSrORNC9bnuJUX
	Bq+A45QjzmyJrUWR9+o/GV0xge1XRi1AbyaKsp9+u3ODZXjAt23g2RLeVXVYcDVnztQGtY
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f47bc32f35mr29221055ad.28.1796999800508;
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
X-Proofpoint-GUID: 8kQZtGYHioIh9gjAI3qA_x5sLwNiO_Dg
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 8kQZtGYHioIh9gjAI3qA_x5sLwNiO_Dg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX+ReVbcxSBHNn
 yf2C7ejQr3pkPm8BnhEKYhqQkeMbFgDBM3fOW7frekCBFxAoLCE1OSRK4qhmnc614U4h3uerNfn
 CHXWN2+TmHXi7/1gEbsvqRx+51WkqIhnA7Fg+saVAZLrBN9dgbkX/wXDxz/AnAaSqDyIwv16lJG
 cHPGK4VPonV2S7mp3zTRjqagnOxSeUWfrGddcXriHJy8l57kS33Ia/CuwnlZ2VP4cSminh0MQ78
 VvlYO+7rTKEtPRLIGKJUUyK5Vzu8zK0HjfU4hqkcHJ6vhZjmGQlelhYJoPhrrN9Ihkts+8XFGuz
 d1S8NtdMd2EgcrucZO7QYXPofr42D/cwWNjfqD7wcFFYdPD0vgWX9GDjjxjEqYSqwZQONsjRnx3
 x2/pfbkd5lwTUL8/If0yJ8F6uszyYF/aGyp0t7GCjIK5TKrfZbEc9Ti4FDjnqkVrcj6CQrDoZIn
 xZe/miC3FAYAUtW8QTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5FB72vks5WVz
 wIXCs/uo3r/NB+vCP+hIj33dfzBhgbEX9NVWwPj+l7ooahVny7GCXtp2qxrG5m9bL5e3qJGjqqO
 JqZbDF+YmvTllmiFABoNbRUETttMWNU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063643_400862_5693A963 
X-CRM114-Status: GOOD (  27.57  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCA5OjE04oCvUE0gUm9uYWxkIENsYXZlYXUgdmlhIEI0IFJl
bGF5CjxkZXZudWxsK2xpbnV4LWtlcm5lbC1kZXYuYWxpZWwuZnJAa2VybmVsLm9yZz4gd3JvdGU6
Cj4KPiBGcm9tOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KPgo+
IFdoZW4gYSBwb3dlciBkb21haW4gaXMgZm91bmQgYWxyZWFkeSBwb3dlcmVkIG9uIGF0IHByb2Jl
IHRpbWUgKHR5cGljYWxseQo+IHRoZSBWUFUgZG9tYWluIGxlZnQgZW5hYmxlZCBieSB0aGUgYm9v
dGxvYWRlciksIHRoZSBkcml2ZXIgcmVnaXN0ZXJzIHRoZQo+IGdlbnBkIGluIHRoZSBPTiBzdGF0
ZSB3aXRoIEdFTlBEX0ZMQUdfQUxXQVlTX09OIGFuZCBuZXZlciBjYWxscwo+IG1lc29uX2VlX3B3
cmNfb24oKS4gQXMgYSByZXN1bHQsIHRoZSBtZW1vcnkgcG93ZXItZG93biBiaXRzIG9mIHRoZSBk
b21haW4KPiBhcmUgbm90IHRvdWNoZWQuCj4KPiBwd3JjX2VlX2lzX3Bvd2VyZWRfb2ZmKCkgb25s
eSBjaGVja3MgdGhlIHRvcC1sZXZlbCBzbGVlcCBiaXQsIHNvIGEKPiBib290bG9hZGVyIHRoYXQg
ZW5hYmxlZCB0aGUgVlBVIHdpdGhvdXQgd2FraW5nIGV2ZXJ5IG1lbW9yeSBibG9jawo+IGxlYXZl
cyB0aG9zZSBtZW1vcmllcyBwb3dlcmVkIGRvd24sIGFuZCBub3RoaW5nIGluIHRoZSBnZW5wZCBm
cmFtZXdvcmsKPiB3aWxsIHdha2UgdGhlbSBzaW5jZSBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0
KCkgaXMgYSBuby1vcCBmb3IgYW4KPiBhbHdheXMtb24gZG9tYWluLgo+Cj4gVGhpcyBpcyBhIHBy
ZXBhcmF0b3J5IGNoYW5nZTogYSBmb2xsb3dpbmcgcGF0Y2ggZHJvcHMgdGhlIGV4cGxpY2l0Cj4g
SEhJX01FTV9QRF9SRUcwIHdyaXRlIGZyb20gdGhlIG1lc29uX2R3X2hkbWkgZHJpdmVyLCB3aGlj
aCByZWxpZXMgb24gdGhlCj4gcG93ZXIgZG9tYWluIHRvIHBvd2VyIHRoZSBIRE1JVFggbWVtb3J5
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxp
ZWwuZnI+CgpUaGlzIGxvb2tzIGxpa2UgYSBzdGFuZGFsb25lIGltcHJvdmVtZW50IGZvciB0aGUg
cG1kb21haW4gZHJpdmVyIHRoYXQKSSBjb3VsZCBwaWNrIHVwIGZvciB2Ny41PyBQbGVhc2UgbGV0
IG1lIGtub3cgaWYgeW91IHdhbnQgbWUgdG8gcXVldWUKdGhpcy4KCktpbmQgcmVnYXJkcwpVZmZl
CgoKPiAtLS0KPiAgZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYyB8IDE5
ICsrKysrKysrKysrKysrLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyks
IDUgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2lj
L21lc29uLWVlLXB3cmMuYyBiL2RyaXZlcnMvcG1kb21haW4vYW1sb2dpYy9tZXNvbi1lZS1wd3Jj
LmMKPiBpbmRleCAzMzhmNzBkNzdiZjAuLmIzYWU1Y2Q3YmVhOCAxMDA2NDQKPiAtLS0gYS9kcml2
ZXJzL3BtZG9tYWluL2FtbG9naWMvbWVzb24tZWUtcHdyYy5jCj4gKysrIGIvZHJpdmVycy9wbWRv
bWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYwo+IEBAIC0zOTIsMTEgKzM5MiwyMSBAQCBzdGF0
aWMgaW50IG1lc29uX2VlX3B3cmNfb2ZmKHN0cnVjdCBnZW5lcmljX3BtX2RvbWFpbiAqZG9tYWlu
KQo+ICAgICAgICAgcmV0dXJuIDA7Cj4gIH0KPgo+ICtzdGF0aWMgdm9pZCBtZXNvbl9lZV9wd3Jj
X21lbV9wb3dlcl91cChzdHJ1Y3QgbWVzb25fZWVfcHdyY19kb21haW4gKmRvbSkKPiArewo+ICsg
ICAgICAgaW50IGk7Cj4gKwo+ICsgICAgICAgZm9yIChpID0gMDsgaSA8IGRvbS0+ZGVzYy5tZW1f
cGRfY291bnQ7IGkrKykKPiArICAgICAgICAgICAgICAgcmVnbWFwX3VwZGF0ZV9iaXRzKGRvbS0+
cHdyYy0+cmVnbWFwX2hoaSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRv
bS0+ZGVzYy5tZW1fcGRbaV0ucmVnLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZG9tLT5kZXNjLm1lbV9wZFtpXS5tYXNrLCAwKTsKPiArfQo+ICsKPiAgc3RhdGljIGludCBt
ZXNvbl9lZV9wd3JjX29uKHN0cnVjdCBnZW5lcmljX3BtX2RvbWFpbiAqZG9tYWluKQo+ICB7Cj4g
ICAgICAgICBzdHJ1Y3QgbWVzb25fZWVfcHdyY19kb21haW4gKnB3cmNfZG9tYWluID0KPiAgICAg
ICAgICAgICAgICAgY29udGFpbmVyX29mKGRvbWFpbiwgc3RydWN0IG1lc29uX2VlX3B3cmNfZG9t
YWluLCBiYXNlKTsKPiAtICAgICAgIGludCBpLCByZXQ7Cj4gKyAgICAgICBpbnQgcmV0Owo+Cj4g
ICAgICAgICBpZiAocHdyY19kb21haW4tPmRlc2MudG9wX3BkKQo+ICAgICAgICAgICAgICAgICBy
ZWdtYXBfdXBkYXRlX2JpdHMocHdyY19kb21haW4tPnB3cmMtPnJlZ21hcF9hbywKPiBAQCAtNDA0
LDEwICs0MTQsNyBAQCBzdGF0aWMgaW50IG1lc29uX2VlX3B3cmNfb24oc3RydWN0IGdlbmVyaWNf
cG1fZG9tYWluICpkb21haW4pCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBw
d3JjX2RvbWFpbi0+ZGVzYy50b3BfcGQtPnNsZWVwX21hc2ssIDApOwo+ICAgICAgICAgdWRlbGF5
KDIwKTsKPgo+IC0gICAgICAgZm9yIChpID0gMCA7IGkgPCBwd3JjX2RvbWFpbi0+ZGVzYy5tZW1f
cGRfY291bnQgOyArK2kpCj4gLSAgICAgICAgICAgICAgIHJlZ21hcF91cGRhdGVfYml0cyhwd3Jj
X2RvbWFpbi0+cHdyYy0+cmVnbWFwX2hoaSwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHB3cmNfZG9tYWluLT5kZXNjLm1lbV9wZFtpXS5yZWcsCj4gLSAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBwd3JjX2RvbWFpbi0+ZGVzYy5tZW1fcGRbaV0ubWFzaywgMCk7
Cj4gKyAgICAgICBtZXNvbl9lZV9wd3JjX21lbV9wb3dlcl91cChwd3JjX2RvbWFpbik7Cj4KPiAg
ICAgICAgIHVkZWxheSgyMCk7Cj4KPiBAQCAtNDc4LDYgKzQ4NSw4IEBAIHN0YXRpYyBpbnQgbWVz
b25fZWVfcHdyY19pbml0X2RvbWFpbihzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2LAo+ICAg
ICAgICAgICAqIHByZXBhcmUvZW5hYmxlIGNvdW50ZXJzIHdvbid0IGJlIGluIHN5bmMuCj4gICAg
ICAgICAgICovCj4gICAgICAgICBpZiAoZG9tLT5udW1fY2xrcyAmJiBkb20tPmRlc2MuaXNfcG93
ZXJlZF9vZmYgJiYgIWRvbS0+ZGVzYy5pc19wb3dlcmVkX29mZihkb20pKSB7Cj4gKyAgICAgICAg
ICAgICAgIG1lc29uX2VlX3B3cmNfbWVtX3Bvd2VyX3VwKGRvbSk7Cj4gKwo+ICAgICAgICAgICAg
ICAgICByZXQgPSBjbGtfYnVsa19wcmVwYXJlX2VuYWJsZShkb20tPm51bV9jbGtzLCBkb20tPmNs
a3MpOwo+ICAgICAgICAgICAgICAgICBpZiAocmV0KQo+ICAgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiByZXQ7Cj4KPiAtLQo+IDIuNTYuMQo+Cj4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4
LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8C0606A32C
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 16:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nD35gLJN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukwiq0KC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7Tu5ow/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=krlZ0hteqhNW7EzX/+rg05YzvaiZ9QsrsLGiVuj3j3c=; b=nD35gLJNLrJYOtTRUiN5b2bF29
	jgDbrsci6yRal1vhWChLqKgNM3pbSgiZqS9OE6wuDoAtuf2W0FjlhVqFWnLnJMMuwH1rmx9LNcNQh
	IWiuQ3Czaa39+CxBsvq58SKCUSd10pI0ztbdAbP+3d5YRvZg0oc/kpD3Dw2LItvIq+96tN3Wz2lgq
	sAKIm6ZnSrnOdvTjOsCy5/R379rvYa8E+IW8r0WThmbIPA1F8ubxaLwj9tiCd77DzLFutqhyiM1pt
	/QNgxzzefyG4iJdTW/B34kbpkl2XSO1h/BUdcdbmMNNoSFT5y7c2dv3LwRg3pWDHJsOXcGcuH4kTh
	F/cFRs/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kB-000000089qH-3fBN;
	Mon, 14 Dec 2026 16:17:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8k4-000000089nI-22aH
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 16:17:40 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBENx1297578
	for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 16:17:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=; b=Ukwiq0KCXAt4pL6y
	Uo8greEcS+iOtsAYCTUm3FM7xlOswTghapCeeDbuS5EMo0rvW8dzksyp54Mq/rqZ
	C8mc0sQgjmqmkyiCBtm6MGiX0w2p4bEtcJLNduXl0UjK2O40RMyYs/Q3rsAAqAEx
	WDm3Oep5YKfzpAiqS4qJTwodaICzoPA7m9mR0YgRZxcWg9O93FUPAH9Vi/AobA19
	+YACemFqFsZyRw9pryLHtWY/mnk34afTJK5QkhFu9Q7MmiZlKv68g57esB06eJ/c
	eHLuw3Vdhgwz4NbuHrE+xhTTCLwHW+u2sGj4t39f7F+L1suX2MyyUWY063MvZ5at
	U3oPjQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsk5dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 16:17:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so1865015ad.1
        for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 08:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265054; cv=none;
        d=google.com; s=arc-20260327;
        b=CgaXul7T2Y45NbVToETu9QuF1bVz6hgZvqw0iZxwz43vBmVW2REOMGZ1jDNEcvDqN4
         m7At5ygUp0EvCQGHRx3jf5TWHvGBNFzcJqWJ7aXXGnHLdHokprA1huXc6vGtlrOx5YuU
         ur6IRr5tiZu/tJJlvprLgMagSpSGGKPoVwsonJFtvEx1GNksKXKMQeMxXAVy2gv5xQ8o
         GW9eJNr183ZlGz3O0z/pvPnbYPJv/xWd72DcFBz4GpdNlGa7pdK3eERVkiiVour/mMvE
         wlrs4TgNaBexfjANmyhquwpSeBPButBHh/R+sDqivLxvl8opVhNsTvuf/LSYH2WDPFOf
         OM3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        fh=J+Ciu7ndKb0PBOtiDpHWVINcPOzp30l9fSv6QSy+9Y0=;
        b=CxmG684xDEy7+xUqiR0Ab4vcyotQxiGKNyReQ9J7zw41NXYO+PjrX85IhKnUx102f0
         XmyobU6Io4WbbiaE+Zd9zmh8mSVJvnTGD67Q2UmJBvATzdbNyHHSL2qQqHma0vViMa/J
         5uzaGmIVtBU5CxdAdlfmIpYULwnrkfbpTAPlOX9EqKkcpNRuQZO9+zaapRLNpy1lzV57
         Atae5MS2m21t9Y4cFqrrgKpZzy4W8aygD60LmJjclvw7kBnusKXtw/xJits0J0wnAfRB
         NJ6LgJUZHcVo9B6lldVgFgBnoPA/BU/7KjA/7FDXVU+eVmMkiKDszq86O1AoR7FUHWj1
         9TTw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265054; x=1797869854; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        b=Z7Tu5ow/NOxqLgN7tZ3Ce46dseyIBgDxSyzVTwK247N3f969B9R8ogHyCDNrKc9FV9
         53Y4ZzME8dutCyA9GzF//ZT4TvW374IhvsuqVdhLjhg0LmG/Qm/56vJvUScb5r1OCdcP
         Pqd63vDirLbJlvo5JTEY8gMY6rz/0wI3Mw674FAqE53sNEDZxEfsEQgYjVzMSuVt+7Gf
         AnWxvVC/xXFK75iSvnfcESOmDFbYEYk61h8an9MjITaKg/z7PbSD7aJNdh/TTP+OeKIB
         wgZqs4geC7CzoiAkteJnXylo+cAhGUalqHI5k6KBIUhP7+DA5IMNscPRZEB3n4iWxSEZ
         YUjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265054; x=1797869854;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        b=JffqJtjBaBHwDGChCGM0RCdiWAliHOhdLpmmNDzukvlgwS5AgH3P03viNQ+1290MkN
         nzLtHjvNrjigHp/gHWqHCcmAitJfEi9D2y/6qNYhLhJKxyLRwRxOELxmyS9DVu9q7GxB
         497RdnFvQdM2zwn2YTl5gX3eCwGfQ18uLOESAkoz0bpChgJA5ER4sDNfBTuK4rxc64aO
         DREf9LuVXsdmFTEDfBYIW2woqwcwKKmpn58ufV++MBnvi/f/fsZcqJ92+VVm/vjO1yY1
         3NKRh2cL4cbJqhQ/YfxJ7cO8wif0LMQSbXA8Ithyvct00D842zjgk8qRA8r1r4ea+Jpo
         Cd2A==
X-Forwarded-Encrypted: i=1; AL+hErEeYXnPC6rFUDKDhDQ9+qk16cLuwo2dizZBl1p7bmeEQoMGQQK/CNL/zZvVnh49rz14ohj8afUqtJCD7o/K@lists.infradead.org
X-Gm-Message-State: APuU4Z/SSMA2t8aGq5qy9K88ADz06m7N7nLOgB2pz1siKiVJowvx9siR
	dyukcLyyWV5UHI6SoPI59AkzkPPcl0CNLVyt+yQ9o4Ccu5vMuKZYwdm2m/OJbRRVoKgii7rZzol
	cGm1wvv6Lqh8iGShek1KJ4yNM+bKvQCYuHq0+986lj/2wpLEVgn48l5pI7GZMoO6V08f4rUEt9l
	SpSPVEQmPDMDEgK0/W3Th/X7KmfWIa5DH7cyW0hdKClWq7k06j
X-Gm-Gg: AZFdTZeIX1L6DyEg0s1PXHAfe7cOd/V9csjGNQqaogSdsBkripiHRV5PKPk4ITdWP/X
	QvNz+OIoVMFMY+Bd61/bVs9wgUwIElvgnYWYlEyF9Fe0CXkvLvSKO4rUWbR2Up4gcIZ9SO1sMvC
	tLl9MTRIAIrAvivF43hUDi64n9wZAMjJx6rj8WCxBNf0w0jeeU7M50d+SjmenEIh9NYc9F
X-Received: by 2002:a17:903:3846:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f4faf02b42mr4562065ad.12.1797265054203;
        Mon, 14 Dec 2026 08:17:34 -0800 (PST)
X-Received: by 2002:a17:903:3846:b0:2f1:6bf0:af1f with SMTP id
 d9443c01a7336-2f4faf02b42mr4561455ad.12.1797265053691; Mon, 14 Dec 2026
 08:17:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123191703.179283-1-lee@kernel.org>
In-Reply-To: <20261123191703.179283-1-lee@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:22 +0100
X-Gm-Features: Aa3M54pgrvKZh94qZ-TGnUBvrX36Pqype1_VgVCXm-quitTEu3UIi3SgSycx_4A
Message-ID: <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>
Subject: Re: [PATCH 00/13] mmc: Assorted bug fixes across MMC host drivers
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
        =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
        =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
        =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
        Aaro Koskinen <aaro.koskinen@iki.fi>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
        Al Cooper <alcooperx@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Allen Pais <allen.lkml@gmail.com>,
        Apelete Seketeli <apelete@seketeli.net>,
        Aubin Constans <aubin.constans@microchip.com>,
        Binbin Zhou <zhoubinbin@loongson.cn>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Cavium Inc <support@cavium.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Georgi Djakov <djakov@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Hiroshi DOYU <Hiroshi.DOYU@nokia.com>,
        Huacai Chen <chenhuacai@kernel.org>,
        Jaehoon Chung <jh80.chung@samsung.com>,
        Jan Glauber <jan.glauber@gmail.com>,
        Jarkko Lavinen <jarkko.lavinen@nokia.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Josua Mayer <josua@solid-run.com>, Juha Yrjola <juha.yrjola@nokia.com>,
        Kamal Dasu <kamal.dasu@broadcom.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Lars-Peter Clausen <lars@metafoo.de>,
        linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-mips@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-omap@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Paul Cercueil <paul@crapouillou.net>, Phil Blundell <pb@handhelds.org>,
        Pierre Ossman <drzeus@drzeus.cx>,
        Pramod Gurav <pramod.gurav@linaro.org>,
        Ritesh Harjani <riteshh@codeaurora.org>,
        Robert Richter <rric@kernel.org>, Samuel Ortiz <sameo@openedhand.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, Tony Lindgren <tony@atomide.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX0Bvfhhx3l6gV
 nT3vdMXNKgBqdnrAMlutnpv9AenFtRMIeSjkBWyuH4ey1RI4FC+8YHnHN7BGYZUf5ONgtEWwq1A
 QiMxBOO5489xkXWcFssTXvBBommBI/s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXwXe1ped/CdO8
 51xHr9PhVMVCUbciE6m10USaTzjvRMn5RF0aGqxegQCp3X4JFiShPGyaJHaeciujh3cXG4U7Me8
 w4Dt7z5FtDhUtNKJ5EfL8bqyi8yY3iMrogmeOX1nTLkBTw2B/z65zlHmeQH0kLgeicOEgeDVR0T
 QHjqHIdthzacvRPCFb8q4uXSg7/Q2RfNf/lkp0hbNPhLr03Ydz4goSIY2Uc6EimRQ3aP0kVgnYi
 jCVdwqKFFKMLR/3DS9UHJI4nfEwctUe+AGeBMNhM6KSVrd7HNnM7HUTzClxO9EfRTVE7W5pA7/G
 p0HE/fUwc0Geh9D75WEKHzEf0pK68+Vdo6Y6BRbEgM0fAEzQLA7dhkAobhDWTGz1muoeslwB4yC
 Nu/fWj/gMQopSAtxQa4j+rIghfrsnwpf2BzqgvPioH3ZHfcARfaeAp4cyoXG2qqpfLVNbhyiRk5
 EHRmEnfMA5msu0QZXDQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b20169f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=IpJZQVW2AAAA:8 a=QyXUC8HyAAAA:8
 a=pGLkceISAAAA:8 a=CjxXgO3LAAAA:8 a=48XaioKIAAAA:8 a=XYAwZIGsAAAA:8
 a=Q-fNiiVtAAAA:8 a=zAyngx5bAAAA:8 a=7CQSdrXTAAAA:8 a=9qxNCY_qAAAA:8
 a=hD80L64hAAAA:8 a=7_-gzSzUAAAA:8 a=EUspDBNiAAAA:8 a=yC-0_ovQAAAA:8
 a=JfrnYn6hAAAA:8 a=mK_AVkanAAAA:8 a=KKAkSRfTAAAA:8 a=ER_8r6IbAAAA:8
 a=EVRWDX4zAAAA:8 a=LpQP-O61AAAA:8 a=Js0LpgGrAAAA:8 a=s8YR1HE3AAAA:8
 a=2KMo9-giAAAA:8 a=LDBv8-xUAAAA:8 a=mWjMtPlkEEM1H6j_AV0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=IawgGOuG5U0WyFbmm1f5:22 a=ZApkQu4vJy3rImj-Ra2O:22
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=4LA4qAFo6bo561LpWNDU:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=nDOtjJOgdVjDZ0Gs-Dcn:22 a=1CNFftbPRP8L7MoqJWF3:22 a=3gWm3jAn84ENXaBijsEo:22
 a=cvBusfyB2V15izCimMoJ:22 a=9LHmKk7ezEChjTCyhBa9:22 a=IEsLV7pCC3do9GdgVQpQ:22
 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-ORIG-GUID: PDsaPyjNDT4_KF403evWHmhlKPYlk-K6
X-Proofpoint-GUID: PDsaPyjNDT4_KF403evWHmhlKPYlk-K6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081736_655839_C3DA6423 
X-CRM114-Status: GOOD (  16.66  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMjMsIDIwMjYgYXQgODoxN+KAr1BNIExlZSBKb25lcyA8bGVlQGtlcm5lbC5v
cmc+IHdyb3RlOgo+Cj4gVGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0ZWQgYnkgU2FzaGlrby4KPgo+
IE5vbmUgb2YgdGhlc2UgY2hhbmdlcyBoYXZlIGJlZW4gdGVzdGVkIG9uIHBoeXNpY2FsIGhhcmR3
YXJlLgo+Cj4gQ2M6ICJNaWNoYcWCIE1pcm9zxYJhdyIgPG1pcnEtbGludXhAcmVyZS5xbXFtLnBs
Pgo+IENjOiAiTmlrbGFzIFPDtmRlcmx1bmQiIDxuaWtsYXMuc29kZXJsdW5kK3JlbmVzYXNAcmFn
bmF0ZWNoLnNlPgo+IENjOiAiVXdlIEtsZWluZS1Lw7ZuaWcgKFRoZSBDYXBhYmxlIEh1YikiIDx1
LmtsZWluZS1rb2VuaWdAYmF5bGlicmUuY29tPgo+IENjOiBBYXJvIEtvc2tpbmVuIDxhYXJvLmtv
c2tpbmVuQGlraS5maT4KPiBDYzogQWRyaWFuIEh1bnRlciA8YWRyaWFuLmh1bnRlckBpbnRlbC5j
b20+Cj4gQ2M6IEFpZGFuIE1hY0RvbmFsZCA8YWlkYW5tYWNkb25hbGQuMHgwQGdtYWlsLmNvbT4K
PiBDYzogQWwgQ29vcGVyIDxhbGNvb3BlcnhAZ21haWwuY29tPgo+IENjOiBBbGV4IER1Ym92IDxv
YWthZEB5YWhvby5jb20+Cj4gQ2M6IEFsbGVuIFBhaXMgPGFsbGVuLmxrbWxAZ21haWwuY29tPgo+
IENjOiBBcGVsZXRlIFNla2V0ZWxpIDxhcGVsZXRlQHNla2V0ZWxpLm5ldD4KPiBDYzogQXViaW4g
Q29uc3RhbnMgPGF1YmluLmNvbnN0YW5zQG1pY3JvY2hpcC5jb20+Cj4gQ2M6IEJpbmJpbiBaaG91
IDx6aG91YmluYmluQGxvb25nc29uLmNuPgo+IENjOiBCcm9hZGNvbSBpbnRlcm5hbCBrZXJuZWwg
cmV2aWV3IGxpc3QgPGJjbS1rZXJuZWwtZmVlZGJhY2stbGlzdEBicm9hZGNvbS5jb20+Cj4gQ2M6
IENhdml1bSBJbmMgPHN1cHBvcnRAY2F2aXVtLmNvbT4KPiBDYzogQ2hyaXN0aWFuIExvZWhsZSA8
Y2hyaXN0aWFuLmxvZWhsZUBhcm0uY29tPgo+IENjOiBGbG9yaWFuIEZhaW5lbGxpIDxmbG9yaWFu
LmZhaW5lbGxpQGJyb2FkY29tLmNvbT4KPiBDYzogR2VlcnQgVXl0dGVyaG9ldmVuIDxnZWVydCty
ZW5lc2FzQGdsaWRlci5iZT4KPiBDYzogR2VvcmdpIERqYWtvdiA8ZGpha292QGtlcm5lbC5vcmc+
Cj4gQ2M6IEd1YW5nc2h1byBMaSA8bGdzMjAxOTIwMTMwMjQ0QGdtYWlsLmNvbT4KPiBDYzogSGVp
bmVyIEthbGx3ZWl0IDxoa2FsbHdlaXQxQGdtYWlsLmNvbT4KPiBDYzogSGlyb3NoaSBET1lVIDxI
aXJvc2hpLkRPWVVAbm9raWEuY29tPgo+IENjOiBIdWFjYWkgQ2hlbiA8Y2hlbmh1YWNhaUBrZXJu
ZWwub3JnPgo+IENjOiBKYWVob29uIENodW5nIDxqaDgwLmNodW5nQHNhbXN1bmcuY29tPgo+IENj
OiBKYW4gR2xhdWJlciA8amFuLmdsYXViZXJAZ21haWwuY29tPgo+IENjOiBKYXJra28gTGF2aW5l
biA8amFya2tvLmxhdmluZW5Abm9raWEuY29tPgo+IENjOiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0
QGJheWxpYnJlLmNvbT4KPiBDYzogSm9zdWEgTWF5ZXIgPGpvc3VhQHNvbGlkLXJ1bi5jb20+Cj4g
Q2M6IEp1aGEgWXJqb2xhIDxqdWhhLnlyam9sYUBub2tpYS5jb20+Cj4gQ2M6IEthbWFsIERhc3Ug
PGthbWFsLmRhc3VAYnJvYWRjb20uY29tPgo+IENjOiBLZXZpbiBIaWxtYW4gPGtoaWxtYW5AYmF5
bGlicmUuY29tPgo+IENjOiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnp5c3p0b2Yua296bG93c2tp
QG9zcy5xdWFsY29tbS5jb20+Cj4gQ2M6IExhZCBQcmFiaGFrYXIgPHByYWJoYWthci5tYWhhZGV2
LWxhZC5yakBicC5yZW5lc2FzLmNvbT4KPiBDYzogTGFycy1QZXRlciBDbGF1c2VuIDxsYXJzQG1l
dGFmb28uZGU+Cj4gQ2M6IGxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IENjOiBs
aW51eC1hcm0ta2VybmVsQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBDYzogbGludXgtYXJtLW1zbUB2
Z2VyLmtlcm5lbC5vcmcKPiBDYzogbGludXgtbWlwc0B2Z2VyLmtlcm5lbC5vcmcKPiBDYzogbGlu
dXgtbW1jQHZnZXIua2VybmVsLm9yZwo+IENjOiBsaW51eC1vbWFwQHZnZXIua2VybmVsLm9yZwo+
IENjOiBsaW51eC1yZW5lc2FzLXNvY0B2Z2VyLmtlcm5lbC5vcmcKPiBDYzogTWFydGluIEJsdW1l
bnN0aW5nbCA8bWFydGluLmJsdW1lbnN0aW5nbEBnb29nbGVtYWlsLmNvbT4KPiBDYzogTmVpbCBB
cm1zdHJvbmcgPG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+Cj4gQ2M6IFBhdWwgQ2VyY3VlaWwg
PHBhdWxAY3JhcG91aWxsb3UubmV0Pgo+IENjOiBQaGlsIEJsdW5kZWxsIDxwYkBoYW5kaGVsZHMu
b3JnPgo+IENjOiBQaWVycmUgT3NzbWFuIDxkcnpldXNAZHJ6ZXVzLmN4Pgo+IENjOiBQcmFtb2Qg
R3VyYXYgPHByYW1vZC5ndXJhdkBsaW5hcm8ub3JnPgo+IENjOiBSaXRlc2ggSGFyamFuaSA8cml0
ZXNoaEBjb2RlYXVyb3JhLm9yZz4KPiBDYzogUm9iZXJ0IFJpY2h0ZXIgPHJyaWNAa2VybmVsLm9y
Zz4KPiBDYzogU2FtdWVsIE9ydGl6IDxzYW1lb0BvcGVuZWRoYW5kLmNvbT4KPiBDYzogU2hhd24g
TGluIDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+Cj4gQ2M6IFRvbnkgTGluZGdyZW4gPHRvbnlA
YXRvbWlkZS5jb20+Cj4gQ2M6IFVsZiBIYW5zc29uIDx1bGZoQGtlcm5lbC5vcmc+Cj4gQ2M6IFdv
bGZyYW0gU2FuZyA8d3NhK3JlbmVzYXNAc2FuZy1lbmdpbmVlcmluZy5jb20+Cj4gQ2M6IFlvc2hp
aGlybyBTaGltb2RhIDx5b3NoaWhpcm8uc2hpbW9kYS51aEByZW5lc2FzLmNvbT4KPgo+IExlZSBK
b25lcyAoMTMpOgo+ICAgbW1jOiBjYXZpdW06IFJlbW92ZSBNTUMgc2xvdHMgYmVmb3JlIGRlc3Ry
b3lpbmcgc2xvdCBwbGF0Zm9ybSBkZXZpY2VzCj4gICBtbWM6IGNhdml1bTogUHJldmVudCBzbG90
X3BkZXZbXSBvdXQtb2YtYm91bmRzIHdyaXRlIGR1cmluZyBwcm9iZQo+ICAgbW1jOiBzZGhjaS1t
c206IFJlc3VtZSBydW50aW1lIFBNIGJlZm9yZSBhY2Nlc3NpbmcgcmVnaXN0ZXJzIG9uIHJlbW92
ZQo+ICAgbW1jOiBtZXNvbi1neDogRmFpbCByZXF1ZXN0IHdoZW4gZGVzY3JpcHRvciBjaGFpbiBE
TUEgbWFwcGluZyBmYWlscwo+ICAgbW1jOiBqejQ3NDA6IFNraXAgRE1BIGNsZWFudXAgaW4gUElP
IG1vZGUgZHVyaW5nIHBvc3RfcmVxCj4gICBtbWM6IHJlbmVzYXNfc2RoaTogR3VhcmQgaG9zdC0+
Y21kIGFjY2VzcyBpbiBpbnRlcm5hbCBETUFDIGlzc3VlIHdvcmsKPiAgIG1tYzogdGlmbV9zZDog
U3luY2hyb25pc2UgdGltZW91dCBoYW5kbGVyIHdpdGggcmVxdWVzdCBjb21wbGV0aW9uCj4gICBt
bWM6IG9tYXA6IFNodXQgZG93biBjb3ZlciB0aW1lciBiZWZvcmUgZGlzYWJsaW5nIGNvdmVyIEJI
IHdvcmsKPiAgIG1tYzogcmVuZXNhc19zZGhpOiBEaXNhYmxlIGludGVybmFsIERNQUMgQkggd29y
ayBpdGVtcyBvbiByZWxlYXNlCj4gICBtbWM6IGp6NDc0MDogQXBwbHkgRE1BIG1heF9zZWdfc2l6
ZSBsaW1pdCB0byB1bmlmaWVkIHR4LXJ4IGNoYW5uZWwKPiAgIG1tYzogZHdfbW1jOiBEaXNhcm0g
Y2VudHJhbCB3YXRjaGRvZyB3aGVuIGVuZGluZyBhIHJlcXVlc3QKPiAgIG1tYzogcmVuZXNhc19z
ZGhpOiBGaXggU0RJTyBtYW51YWwgdGFwIGNvcnJlY3Rpb24gaW4gU0RSMTA0IG1vZGUKPiAgIG1t
Yzogc2RoY2ktYnJjbXN0YjogSGFuZGxlIGFic2VudCBvcHRpb25hbCBzZGlvX2ZyZXEgY2xvY2sg
aW4gcHJvYmUKPgo+ICBkcml2ZXJzL21tYy9ob3N0L2Nhdml1bS1vY3Rlb24uYyAgICAgICAgICAg
ICAgfCAxNyArKysrKysrKysrKysrLS0tLQo+ICBkcml2ZXJzL21tYy9ob3N0L2Nhdml1bS10aHVu
ZGVyeC5jICAgICAgICAgICAgfCAxNSArKysrKysrKysrKysrLS0KPiAgZHJpdmVycy9tbWMvaG9z
dC9kd19tbWMuYyAgICAgICAgICAgICAgICAgICAgIHwgMTQgKysrKysrKysrKystLS0KPiAgZHJp
dmVycy9tbWMvaG9zdC9qejQ3NDBfbW1jLmMgICAgICAgICAgICAgICAgIHwgIDYgKysrKystCj4g
IGRyaXZlcnMvbW1jL2hvc3QvbWVzb24tZ3gtbW1jLmMgICAgICAgICAgICAgICB8ICA3ICsrKysr
KysKPiAgZHJpdmVycy9tbWMvaG9zdC9vbWFwLmMgICAgICAgICAgICAgICAgICAgICAgIHwgIDgg
KysrKy0tLS0KPiAgZHJpdmVycy9tbWMvaG9zdC9yZW5lc2FzX3NkaGlfY29yZS5jICAgICAgICAg
IHwgIDkgKysrKy0tLS0tCj4gIGRyaXZlcnMvbW1jL2hvc3QvcmVuZXNhc19zZGhpX2ludGVybmFs
X2RtYWMuYyB8IDEzICsrKysrKysrKysrKysKPiAgZHJpdmVycy9tbWMvaG9zdC9zZGhjaS1icmNt
c3RiLmMgICAgICAgICAgICAgIHwgIDYgKysrKy0tCj4gIGRyaXZlcnMvbW1jL2hvc3Qvc2RoY2kt
bXNtLmMgICAgICAgICAgICAgICAgICB8ICA4ICsrKystLS0tCj4gIGRyaXZlcnMvbW1jL2hvc3Qv
dGlmbV9zZC5jICAgICAgICAgICAgICAgICAgICB8IDE2ICsrKysrKysrKysrKysrLS0KPiAgMTEg
ZmlsZXMgY2hhbmdlZCwgOTIgaW5zZXJ0aW9ucygrKSwgMjcgZGVsZXRpb25zKC0pCj4KPiAtLQo+
IDIuNTYuMS43NTAuZ2Y3MGRjNjgyY2YtZ29vZwo+CgpQYXRjaCAxLTUsIDctMTEsIDEzIGFwcGxp
ZWQgZm9yIG5leHQsIHRoYW5rcyEKCktpbmQgcmVnYXJkcwpVZmZlCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlz
dApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

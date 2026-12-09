Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EEC606A335
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 13:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mMtif+ZS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOpQ2R6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KVYcQQWYuaukGYPNOl5jjb5fp+y5tyqJH3g7rBgcMZ8=; b=mMtif+ZSJK5xMWyjVThcRDwG2T
	T2QIb6sa8bwA6QZclOQj0OCV7JiXAFYdlTlOPU277RJucEnySIOfgPDufCjPJjIOq27BnQi6Nze/Q
	djMjkRvPieV6k5XDeb9srTeMYc/80w5djoEnUu47PjSS7MmPlR/kaoJgMMRw++BlYaopXwKxpgqvL
	8o9nVKGMqGYNZC16IZYoYW2Lw7WSpY1it7dmNLxY/ne7RhsD+Lk9czp598xEvU3cyaaRbM1v69+yn
	B2FeOWDna3/1Is/QInInDKl9KrUhfyfi1mOsx9vgMUZFK/EKJf2Fvy2QRTPoKeOl2jv3OoJKOz8qT
	1chCIX7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHhZ-0000000C7a6-23c8;
	Wed, 09 Dec 2026 13:27:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHhX-0000000C7ZK-1ooM
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 13:27:20 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhRu1062884
	for <linux-amlogic@lists.infradead.org>; Wed, 9 Dec 2026 13:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3ax9mn/ofTf58q39y3RkDNLG
	6KLQ7HcJYu0WopzqAB0=; b=mcsIl4MOM9h0kKWbXDCsyo640+9WnYSDq37zITJd
	lj5ScIB1SGAu9m6hmck3LMH7DzxdGdgPQHaPqFYR5JlbF03L02ruz0XKDPIH7rRk
	Z/8D/IkNJznkHgpxGGpft/+x9w0G0vEG3qNP0BXYa912UN1TGdorwgfoH1X0w5lQ
	+q/913lbVSJQB88y3UtggpHH9/ZgUOrsOO1WjsjRqeaDBOq9ArYKikAl2oOMlTzR
	JDzbdSLfLQnOzBYturgUuy3HW/iKDolMKaLNXfrG11Cb2Jiy3YUJ7vfmiamBka38
	z3hZvqcpE32MrQVn6whKWSHhDG6L0fUCq8PUhK9o0iMAgA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrf2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Wed, 09 Dec 2026 13:27:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso2191606eec.0
        for <linux-amlogic@lists.infradead.org>; Wed, 09 Dec 2026 05:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822837; x=1797427637; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=GOpQ2R6rkBuiGUUfYq2ZKM+MasNrZBueQtZp9mJ3lESfrn9JYPpvpV43aXy8Drpb1u
         1LESMk1Hrc4S5sFMSuTo7uGUdb25Ke7mI9OCwPfSkN8UtyXbhY0gvLE+usEQKUTrWTmt
         WYXXUxKeYrMld3hwM6icBAt+ARlUpjiVK0RwFAEAB3VNN1Adugirg8UtpSoz+r6ghEfi
         vUr33gO4gl9VPTmyxsyATNOBAak+hoQtWQJpaKIYInz8b7Q2sak9u4evM/7GzwN0T7pE
         W0dLv+yCLZGZQkTAEUnfC7Wl3to4Vi4cAs4pkmiUMCkoxdNsldlJShuZOApgeoJ+MUma
         1Xhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822837; x=1797427637;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=cNtrdKr4E6Yy+RxkdI4Czpg19gaJiksZkSekFCvn6jcyzNR18o9z/Ygmj5Qtnf49lc
         gEVa8j7DTc2q8hBijtqxJL+YWNHFwGcjaQPP5EZm1Z/UwrGSdI7gorQT2tESYWRt9EU0
         xxRo2A6G6AzPoLpV5H3d8M/jI95fqF5WX1ilOuQfvExIeUsv4nF1J7K/eUWJxMe+x/Dl
         x/U215WD1zz+Q0DlLmtPIjrcjvvw9Rz4TtF9bw7yxFU1hEHRlsAsUuYOzCxGhw4rErcq
         yWuOVkuyvazUHInh66rKsqHp4wYZzRTeFdP36MRLYotv2FOgBpB/HJxab+z08u/MVWZy
         GUGg==
X-Forwarded-Encrypted: i=1; AL+hErF9AyOAs64W4BqVk0XZToA6A5EubDsLnceK87VyeTz7F5P0aFGWrgUitFtfJDSwlPUyro7lIMZpu/LyCPaI@lists.infradead.org
X-Gm-Message-State: APuU4Z+mwc1Nf+XjgbNmesVyP5AXlqvKv9ljeVXmNicCaFXVOH+iM+dW
	47YgQoREwIZ6ZpqhAHICMy8wmjoSYzL6WM/E6Vt+puz2A+uq7uGyxG9YF6QRwSAN54WiMhlgQ0t
	GCa4V80cks9HMT9eD0WwwHXihNxJNjBrxjBsL1hx0qghxdsEIpJfrmxq7PwZtLfdz7+cAliou0w
	==
X-Gm-Gg: AZFdTZdDnhmoJa3CWFlUCd/LBGhMkQRv8yNTCiHnr2Od/vcCr5OQyyn+5FuyZn3VJa4
	BlFidikE9lR1TZdVRQfDK8k2tnmI7wjTPzp3aKVEHDwqLBj+1ecgz6TMhMz1l26yRokHuo2FY8x
	5IMXAxJaJTspeHWsTuGLNrk5ixnjnxjAj52Z4w1FxJg1SOREZm/d4By+XpXuPT2yG4v2QMJQfh8
	GA+cN6s8cl+7PeHsfVb93fkJrMfZNY9foiIph0lIwHfTMDGnGkbhJ12In6UYH7X1/s78u1ED5p2
	uD0tDGJGAymuC7dv6GQGkn3T3HQkG8T7pUx03cOoQ9AuaXNdkmphgqqc1vX7BTXGvbYbwkyc2Xn
	GKMGJoxne3+npPzdojoTamWQ52xBBdPHhqLpGysQZVPC1jbIN+MlSptjR8n4EmZAviKBQuOGdzb
	uUR00uu2gnL1yFyw==
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947449c88.1.1796822837380;
        Wed, 09 Dec 2026 05:27:17 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947424c88.1.1796822836914;
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm9627645c88.3.2026.12.09.05.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Date: Wed, 9 Dec 2026 21:27:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Jani Nikula <jani.nikula@linux.intel.com>,
        Rodrigo Vivi <rodrigo.vivi@intel.com>,
        Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
        Tvrtko Ursulin <tursulin@ursulin.net>,
        Francesco Dolcini <francesco@dolcini.it>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org, intel-gfx@lists.freedesktop.org,
        intel-xe@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH v8 6/9] drm/msm/dp: don't take extra references on
 multiple plug events
Message-ID: <axlXKDfj34f_SNVp@QCOM-aGQu4IUr3Y>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
 <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b195736 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JkxURQyaf2HWDfi6YhsA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX2bvMox72MQk/
 RexqkrVS2SxZNysqUCCHNpdkdZP/ETJKIvi6MK5+HJwtZRl186F69N3USAsFG4PB4z8N4b7W5jD
 WZqJLFOfigd6v5s8BLFwf1O2lSAellk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX82jPwTRPcYuI
 D8eXshdaCDa5sLrrwIgheyLrpzePxSoM51K0HOww8rR+Gd3PPgjrDYjxmhyVU9kH1j+q6qwZuGo
 eCYhgd3XjIPLB3gOBMEamMgKbSdoySaUemblk0OojficY0n/EiO7mzKQxAjlBqNGyXCibZrmzUT
 GcRtIWLk5Fx8rBC9cciXvAdb8DRsDeveIoEf863VKe8KnwFrzqBguqVt7jsw2kEp7+97e34jeNg
 COw6/LVsQB7Zf0C5LBlqISITFa1/4v78xDO3wzo/npS6piSgd/DgY4VuvjJPGjdfhcnEbpiLNr0
 U2M7ZtaVIja0NIrPazzkPDdLb2kA39qxXBSw9EilHDmmk+2XyT6iVjpBeo+0eBgmHpBVxx9cJB/
 XuCGIV6GziflevSufadVLs/JglibUJ+4rYkR7dQ6+7bgFaKh2PDdJwI1njuLfcYXVAEI4/K1le1
 wpRXYiyVwfrQGgBAKBA==
X-Proofpoint-ORIG-GUID: 3ZNMcuxBgpfSivnKx7lBTw9dDKzpy8Rl
X-Proofpoint-GUID: 3ZNMcuxBgpfSivnKx7lBTw9dDKzpy8Rl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052719_586149_2BD033CB 
X-CRM114-Status: GOOD (  13.32  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Oct 24, 2026 at 03:35:22AM +0300, Dmitry Baryshkov wrote:
> The upper layers might signal multiple sequential HPD plug events. Don't
> take extra references and skip all further HPD plug events until we
> receive the unplug event.
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This change landed on linux-next as c354a5ff0cef, and is causing a DP
regression on Nord Ride/RRD.

  [    9.540062] msm_dpu ae01000.display-controller: bound af54000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541255] msm_dpu ae01000.display-controller: bound af5c000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541290] msm_dpu ae01000.display-controller: [drm] Using Transparent Hugepage
  [    9.541751] [drm:dpu_kms_hw_init:1193] dpu hardware revision:0xc0010001
  [    9.718545] [drm] Initialized msm-kms 1.13.0 for ae01000.display-controller on minor 0
  [    9.720976] msm_dpu ae01000.display-controller: no GPU device was found
  [    9.774131] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.827722] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes
  [    9.829897] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.879727] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

I just sent a fix [1] for that.

Shawn

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

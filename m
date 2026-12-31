Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F3A606A68E
	for <linux-amlogic@archiver.kernel.org>; Thu, 31 Dec 2026 07:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2wezeNFc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=pktJYk7h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1sxD+LCcdZw3LSjgB8cNS/fwK0n1lmyTmwUdbw/5AFg=; b=2wezeNFc/CT3gJdsAlX+yIa7Uj
	PcNZ73y+p2PUPsqCDO3g718v1VaQKokvXYXJpYaGeDrisXKF8P+e9sNyHshSShlQ+tLTCpt93kQ6R
	xxHJySWHccq0ShBXnjJjqJyhKEOh/v526oPAoYzxvsp1wk0FTtP5SJeEzxfEKU0FguLfcb91KFOYN
	Juqw8/zApL94in1E32ia6ygzZAuz1bxcfIZEuOaFD22tjMy3ifAAWtLYVgm3wOj2saAToaCivmeRC
	jnyQ1k1e3ukzeQMHwqdG359CdC+2bu//zekwo7zas5fQfG/EvHvY0cviPogvnRtW7teSKCysRft9f
	bLmJmmNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAiz-000000070wP-18tv;
	Thu, 31 Dec 2026 07:37:25 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAiu-000000070uE-3H8j
	for linux-amlogic@lists.infradead.org;
	Thu, 31 Dec 2026 07:37:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v8eMnFAdYGjRdFmq76mJuO0hd4h2OvdBothGAdS7Sp+Hrp0yPvq20dQRPy1aSpEe3nk8wo5XzmaGavb02WUYC2G7MqiUalvFCn3lXJ5AhDVOaZJsQfW6/uTE3Kcr6UoXLb6WVh1w24+LFoFV8p54Xwg1DhxP+W4yF6TyFcJvRWQvYgq2brTbfF3EkYdPL2lpu7MHKENQ2x3kA+DXtQKngulgAoDHIQjJVxdypk58cQ5jSbnwgEy8wv6gQFwEXa4YWewxoJPvDJZK0ObC+PETw1jso5bD7QQrizl4qgu7hj9q5cKxzpuYX5K6rmQ7LeIbCSsT3OVH6MKgCKzXZHtybw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wo5Giqfswi6+PMlqSj6WF9gTpRVBY8kpld6mlE7Dt5k=;
 b=Ho4HGY9xnsMo3Kcs15d/QJX0lb7Sh6MGJlwXRv0FTcHb9MR8B00Y40GjBXX+mH9074kswJsT8hxcb2R8qrfd3FgUB73nQ1AvyBiYpj/XRfAATFsUqqPRi7dnHFQx3KqTZ/pgCgsYq+33aD1GvlSzW7RRUSt/5ggOENI/P0ArS1eXiKGC3CYXNqZlp0KIbAtS30PZBhTAk8iZzglQAMZSFWZSpn2aKGAHTe4+1jYY+DbLcPESC/9Xrs9CRxV7ujpPzDQid1p4vgZqCdatGeVp3uHc4JhIX8KOeInSgQHtPZI9Bn1vo0Lq+D8E8NkLbxqM0nXOElnlnDNKkkibfndTzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wo5Giqfswi6+PMlqSj6WF9gTpRVBY8kpld6mlE7Dt5k=;
 b=pktJYk7hC5QmCT4rp0Yp0zS1PMy/43VBZDzXsRRutPnHPwQ4DbYvkDbi3t6I29fmVctGMpnW8nuYTEaOAnRu5uq5/A5+FuaJLIMem17YCXaSgN6ikxQz/2N1UN9SqoJxH2JV949Di/ZaPH0h2zj+3NBsrFhy1hLsZr+OxebbQTg/Iofltncld6e4yeawcEitIiVeiPPkE9AqiyBVH+STu7AebsqoD5vHZY3MoP+UJ07WeBKnautcj6pcN0ixsxIYVHf2l2Jid8+5hGq6MgF71uiozBSkfZtXyL+ERc9m3iNxi0HMYNEle0CQShDZhdFJVis5rlHQimJ4oyQL6FmRww==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SI3PR03MB9933.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 07:37:13 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 07:37:13 +0000
Message-ID: <506a98be-791e-4c2e-9728-aea7b4598db2@amlogic.com>
Date: Thu, 31 Dec 2026 15:37:10 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v5 02/16] clk: divider: Reject a zero rate in
 divider_get_val()
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
 <sashiko-outbox-292795@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-292795@kernel.org>
X-ClientProxiedBy: SE2P216CA0146.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c8::6) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SI3PR03MB9933:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea3175c9-264f-4e79-a543-b5299d541cea
request-id: cde37fed-f50a-45de-c664-08df6710e29c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|376014|366016|1800799024|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: A2qk/Fy0RNEC75hrR6f9qG/j3r5W1J1Hi8EKnbkiYZAN3kFPw0WZSsnBKQ2zRmyKqcWfrAZfeuFFaJG1VeCj5fSbHXRyUVAuCDPjsGDWmijPevtgESO9Cwmv8ah8TmQYZXQnxdveenlqxPEmPXf2ikt6p8MM2qjLsLknjVNu8122iNbmrRIBwqFp9w1nq/X88k7wGCalzD3ETSwsW1Em1Slhh0Pe/gcARKCuhk322mB/xJfGKrT7V6Hgl5wfSyQrpQ5+a1vqvYA5gUZaWVaXpcwBk5ROWUZ7G57dwoP74P5GbKOBNZDSLeeb3l6zpQBnAJmW+Ymq+4CbcvUhEEbqESX/XI10OPBIv/KfQMzh94qdEHY8Zaq3YzPGW20MPQMYqzBzNTLgmBwitEwfWyCl2aESYw5O50Kz1z0L5RDdfoJvoahd3enrvSlPVYCFKOQC4G11UESBs5Z8ifetKMkiUZOyMZic5uj0pZMBEkP6NykyAYl/yi6l9QOd91HD8JgUs1/vDKEC6ic/vOQ2BmVJCmaWvVR45HxymgKninf+foPb3Y63gdG5cofyHfhRuJcF5MtF8kDgbmjoEmXE1yrFUXKMXALAmq4r/qcw8pMYDdY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REdTeWkzSTIrV2NVY09tWjIzM0NEdUVpdGJ0Nlk4NEowdjl1VUlxd1hiMUpL?=
 =?utf-8?B?RytnMVZ3andpaUNBY0NFQU5uR2VqZWRuUVQzMGZObWJRVmxpRkZpbzFzd1Mw?=
 =?utf-8?B?SDRVZFRhaXFJd0NwdDlLM0JLMHBwSjlTR3NlM3J6Zit4OVg0SExaUjVUNlFi?=
 =?utf-8?B?MkcrN3d4Q0hiWGR5SEE1NlFmUmJ2ZVBkYmlzY3NGUkZZalBkeStybE50aklq?=
 =?utf-8?B?Vm1WTEl4bWZRcWdsUGJPeEN0UUhtaTNzUjlSRnF0RHhxQWVFLytFbXlRNmRY?=
 =?utf-8?B?YUxGY2NYYkRlbGQyL2N2ZmRMZDkzbEdwK0V6N3dDTHdHNDVOL1l3Y2x5THFI?=
 =?utf-8?B?TGZLcXBQamFZRXZUL3hDTGdUZk9aRGVaOUpUaWsvQk1ZWUNIN1RqMjV4aGd2?=
 =?utf-8?B?YVMxQjNtSkxCZjhHY0tyUkRrQzUrTXZvSDdrdnRWWmhRcFNHTSsxTGM3RXJo?=
 =?utf-8?B?R3JzZ2pJcitPelo3T0RXdXIxUHBYYVcwV1pUSkh0YWdnWmFkNVJNVEY0YjVz?=
 =?utf-8?B?TkZydVdEU2VlUDFLcmZnejhCWlFqZ01zVHpPZ0RjaVZQQktOS1RhUmRFRVQw?=
 =?utf-8?B?RDg5Y25Jam9sTk85Z0Z6RU5OQWZOOThzMDROVVZzQ1VZWU40ZVpYOS8yeHBL?=
 =?utf-8?B?WEpxa3NiendBUVRZV2tXTGlDdHNNOEI1RExkb0tnaVJIOFhFbGI3VDNEL29y?=
 =?utf-8?B?dWMxbzdiVmRNY3N0TjdPeUZyalN6UzZKdFJzK3pJZGladTBhMTYzZndZM1l6?=
 =?utf-8?B?aU1nM2VCM25QRUVuQWxTeHNkSStiS3ovMDdTOHN1M2RUQUhZcXdhQjF3Znc3?=
 =?utf-8?B?RytZWmNuSHkxUElIZjhsVW5WUW5MdzQyWUVzTmRVd0ZJdjZ2dmlkZ1h5Tjhi?=
 =?utf-8?B?cktTb28vUGI2WWZIclpJWWlYT2Fwc091RTRCUHFSK3BMc05tdTdIYXI4YmR4?=
 =?utf-8?B?b2tORzhraStpb2lySjIvbDJ3ZWJVYTVCVE9WMVJaaXd4YkpLeU93SDF2Tk5y?=
 =?utf-8?B?RlRHSmhNdW43TkdncktQZmQxc0tZWitKdm00RUJxMmY3ZGxFaDlyenNBeXIv?=
 =?utf-8?B?NlowNzBUTnlzNDc0ZExmcEpQc0twV2ViMU0rbjZDMHh1U3JsMVRGY3ZlYWR5?=
 =?utf-8?B?UjJNNVkwdkp0UkpFWk1vRnNza1hsRzl3ZWRqTGxTSWdaQjNWQ0M2QTFxUnhQ?=
 =?utf-8?B?b0c0Q3JGQzhYWmZER1RwV016ME5rMzZtb215WEt4MkI1dElMQm9uNnNOQ0FN?=
 =?utf-8?B?SzhEWWlQM0RheExkb0VoK0d3UW1mTThxVS8rZ0t6bnozeUp5V1N2YUNoRU5O?=
 =?utf-8?B?ZzdiYmtocFFIVEJkVldLK0hkQUwyWnBaSmt2RnpaUHhHd2lIZGFyekFOU3Bo?=
 =?utf-8?B?QUJCN2Ewa1dVYjNEeGdCcmdzWTg0aW10dFdsT2hRVXVuNnowaWVMNWFmd1Jx?=
 =?utf-8?B?UW9jRXNCcTQ3dzQ5enRGRUZmY1VKMXlveE9TWjVGdWlSbjhNYlR0OGJndUVH?=
 =?utf-8?B?WVRTS09pcVFCaCtqSzVJWlk3ZWtoMnpvVUhjaU1wZnpzVDdCNHJHZTJpVVZH?=
 =?utf-8?B?akE1UzBPZzZoZDA1QWt0YytyNUcwRnk0YTNhcmNwS2F3OTUrTFAyNURScWNq?=
 =?utf-8?B?R3Flbi91WUN2eUVienZjVmJlMkVZNWQzSC90eVMvalFOc1F6dGQvNFNDOTdE?=
 =?utf-8?B?dDNZVmFsVVhrcTZ1d3IrZnJpbktERmF1NDgvRjFqQ3NhTVI3ZGNQTkxOVmxD?=
 =?utf-8?B?UDBnNWdVL1o1S25nVWdIS1hnNEZCTjFnQ3FweGg4MndLcTdNSUdQb1hVQjBU?=
 =?utf-8?B?cVdrUWdrSnc4SGxYRkd5MEhQM0RzUWMwbnNzT1oxbFNzK0gzU3FVM05mVmxB?=
 =?utf-8?B?YmZ0NTJlaVE0QlczeDF6c0M3a3JrZ0pxSmVmWnpqT1NXY3pUZDNxRXVRT0xZ?=
 =?utf-8?B?Q0V2R1htQllHbkxmU2txZzhOaFRUMlNKSzZiYklHRXUvQjRQOU1IZ0VGRys5?=
 =?utf-8?B?UitWc3NadklQRk43bVZrTmpySXpwU1JhZG1POXlMNmo5aVltMW5OUkx0T1oz?=
 =?utf-8?B?UFJSQWFkbjFneVVSYkg4dEd6M3Z3U254UnNQYjYvc2g5aXBMemZ4NndrbkZ4?=
 =?utf-8?B?U1EwV0Ivc0hGeE8wRnFDWHl6eFphR2tDQi9lMzZKbjlBbnBMQ2daMEFxdDFP?=
 =?utf-8?B?OGJqQ0ZyTEdOV0xQeXlSaTZPbzg2ZmVrS3BQUVZ2TEFrcVdvbHlLZDIvOE9N?=
 =?utf-8?B?YlRhdXZFdkk1WGQvd0NDRFpHdFhTYW5Ed3hzWGZ6YkV4ZWJnbGdjZ2ZXcDBO?=
 =?utf-8?B?a2NZMmppUWk1UXJzSSs4OGhxaHY2RW9pV2UwQXRsR0M5cjBuYmlnQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cde37fed-f50a-45de-c664-08df6710e29c
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:37:13.0619
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xvoiq1i12DldMpy/HLp2qy04WeiOqDSmgTwyzXjelELXhVm+GHy0MxSeSVhWofX3YwrOocu1j6cEnQfe4iT7hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI3PR03MB9933
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_233720_831843_824B7B74 
X-CRM114-Status: GOOD (  12.51  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzMwLzIwMjYgODozMSBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKCgpb
IC4uLiBdCgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiByZXR1cm5pbmcgLUVJTlZBTCBoZXJl
IGNvcnJ1cHQgY2xvY2sgcmVnaXN0ZXJzIGluIGNhbGxlcnMgdGhhdCBkbyBub3QKPiBjaGVjayBk
aXZpZGVyX2dldF92YWwoKSBmb3IgbmVnYXRpdmUgZXJyb3JzPwo+Cj4gUHJldmlvdXNseSwgd2hl
biB0YWJsZSBpcyBOVUxMIGFuZCBDTEtfRElWSURFUl9QT1dFUl9PRl9UV08gaXMgdW5zZXQsCj4g
X2lzX3ZhbGlkX2RpdigpIGFsd2F5cyByZXR1cm5lZCB0cnVlIGFuZCB0aGUgcmVzdWx0IHdhcyBt
YXNrZWQgdG8gd2lkdGgKPiBiaXRzLiAgTm93IGEgemVybyByYXRlIGZyb20gY2xrX2NoYW5nZV9y
YXRlKCkgcmV0dXJucyAtRUlOVkFMICgweGZmZmZmZmVhCj4gYXMgdTMyKSB0byBjYWxsZXJzIHRo
YXQgc3RvcmUgaXQgdW5zaWduZWQgYW5kIHdyaXRlIGl0IHVubWFza2VkOgo+Cj4gZHJpdmVycy9j
bGsvc3ByZC9kaXYuYzpzcHJkX2Rpdl9oZWxwZXJfc2V0X3JhdGUoKSB7Cj4gICAgICAuLi4KPiAg
ICAgICAgICB2YWwgPSBkaXZpZGVyX2dldF92YWwocmF0ZSwgcGFyZW50X3JhdGUsIE5VTEwsCj4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRpdi0+d2lkdGgsIDApOwo+Cj4gICAgICAg
ICAgcmVnbWFwX3JlYWQoY29tbW9uLT5yZWdtYXAsIGNvbW1vbi0+cmVnICsgZGl2LT5vZmZzZXQs
ICZyZWcpOwo+ICAgICAgICAgIHJlZyAmPSB+R0VOTUFTSyhkaXYtPndpZHRoICsgZGl2LT5zaGlm
dCAtIDEsIGRpdi0+c2hpZnQpOwo+Cj4gICAgICAgICAgcmVnbWFwX3dyaXRlKGNvbW1vbi0+cmVn
bWFwLCBjb21tb24tPnJlZyArIGRpdi0+b2Zmc2V0LAo+ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHJlZyB8ICh2YWwgPDwgZGl2LT5zaGlmdCkpOwo+ICAgICAgLi4uCj4gfQo+Cj4gV3JpdGlu
ZyBhbiB1bm1hc2tlZCAtRUlOVkFMIDw8IHNoaWZ0IGludG8gc2hhcmVkIGNsb2NrIHJlZ2lzdGVy
cyBjbG9iYmVycwo+IGFkamFjZW50IGdhdGVzLCBtdXggc2VsZWN0b3JzLCBvciBzaWJsaW5nIGRp
dmlkZXJzLiAgU2V2ZXJhbCBvdGhlciBkcml2ZXJzCj4gKGluY2x1ZGluZyBkc2lfcGxsXzE0bm1f
cG9zdGRpdl9zZXRfcmF0ZSgpLCBzZzIwNDJfY2xrX2RpdmlkZXJfc2V0X3JhdGUoKSwKPiByemcz
c19kaXZfY2xrX3NldF9yYXRlKCksIGFuZCBjY3VfZGl2X3NldF9yYXRlKCkpIGhhdmUgdGhlIHNh
bWUgaXNzdWUuCj4KPiBDYWxsZXJzIG9mIGRpdmlkZXJfZ2V0X3ZhbCgpIHNob3VsZCBzdG9yZSB0
aGUgcmVzdWx0IGluIGEgc2lnbmVkIGludCBhbmQKPiByZXR1cm4gZWFybHkgb24gbmVnYXRpdmUg
dmFsdWVzIGJlZm9yZSBtb2RpZnlpbmcgaGFyZHdhcmUgcmVnaXN0ZXJzLgoKCkkgYWdyZWUgdGhh
dCBjYWxsZXJzIG9mIGRpdmlkZXJfZ2V0X3ZhbCgpIG11c3QgY2hlY2sgZm9yIG5lZ2F0aXZlIHJl
dHVybiAKdmFsdWVzIGJlZm9yZSBtb2RpZnlpbmcgaGFyZHdhcmUgcmVnaXN0ZXJzLgoKVGhpcyBp
cyBhIHByZS1leGlzdGluZyBpc3N1ZSBpbiB1cHN0cmVhbSBjYWxsZXJzLiBkaXZpZGVyX2dldF92
YWwoKSBjYW4gCnJldHVybiBhIG5lZ2F0aXZlIGVycm9yLCBidXQgc29tZSBjYWxsZXJzIHN0b3Jl
Cgp0aGUgcmVzdWx0IGluIGFuIHVuc2lnbmVkIHZhcmlhYmxlIGFuZCB1c2UgaXQgd2l0aG91dCBj
aGVja2luZy4KCkkgaGF2ZSBzdWJtaXR0ZWQgYSBzZXBhcmF0ZSBzZXJpZXMgdG8gZml4IHRoZSBh
ZmZlY3RlZCBjYWxsZXJzIGluIHRoZSAKY2xvY2sgZHJpdmVycyBhbmQgdGhlIE1TTSBEU0kgUEhZ
IGRyaXZlcjoKCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIyOS1jbGstZGl2aWRl
ci1nZXQtdmFsLWNoZWNrcy12MS0wLTdhMjM4NGU1YWI1NkBhbWxvZ2ljLmNvbS8KClRoaXMgc2Vy
aWVzIG5lZWRzIHRvIGJlIGFwcGxpZWQgYmVmb3JlIHRoZSBOIHJlZmFjdG9yaW5nIHNlcmllcyB0
byAKZW5zdXJlIGFsbCBhZmZlY3RlZCBjYWxsZXJzIGhhbmRsZSB0aGUgZXJyb3IgY29ycmVjdGx5
LgoKVGhlIGZpeGVzIGFyZSBrZXB0IGluIGEgc2VwYXJhdGUgc2VyaWVzIHNvIHRoZXkgY2FuIGJl
IHJldmlld2VkIGFuZCAKbWVyZ2VkIGluZGVwZW5kZW50bHkuCgo+IC0tCj4gU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjMwLW1lc29uX3Jl
ZmFjdG9yX24tdjUtMC1kMjQwMGM5Mjg0ZDlAYW1sb2dpYy5jb20/cGFydD0yCgotLQoKSmlhbgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFt
bG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
